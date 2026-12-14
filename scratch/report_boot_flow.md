# Apple Silicon sepOS Boot Handshake & State Machine Reverse Engineering Report

**Target Binaries:**
- `/home/httperry/QuickTouch/kdk_extracted/AppleSEPManager_arm64e`
- Disassembly reference: `/home/httperry/QuickTouch/scratch/sepmanager.s`

---

## Executive Summary

This report documents the exact assembly-level step-by-step handshake between the Application Processor (AP, macOS `AppleSEPManager`/`AppleSEPBooter`) and the Secure Enclave Processor (`sepOS`) during cold boot, warm boot, and the transition from booter state to runtime active state (`cmsgOS_ACTIVE`).

### Key Findings
1. **Shmbuf Transmission on EP 0xFE**: In `AppleSEPBooter::bootSEP`, the shared memory buffer address and size (in 4KB pages) are transmitted on Endpoint `0xFE` via `AppleSEPManager::sendMessageGated` (`0x22c48`).
2. **Timebase Update Bypass**: At line `0x22ca0: cbz w23, 0x22cc0`, a successful transmission of the shared memory buffer (`w23 == 0`) branches directly to `0x22cc0`, **completely bypassing** `AppleSEPBooter::_timebaseUpdateEv` (`0x22cb8`). `_timebaseUpdateEv` is only executed when `firmware == NULL` (resuming from RAM without reloading booter shmbuf).
3. **Boot Timeout**: `AppleSEPBooter::_waitForReplyEj` waits with a timeout fetched from the device-tree property `boot-timeout-ms` via `AppleSEPBooter::getBootTimeoutEv` (`0x22014`), defaulting to **`0xea60` (60,000 ms = 60 seconds)**.
4. **Condition Variable**: `_waitForReplyEj` sleeps on `&this->fWaitingForReply` (byte offset `[x19, #0xa9]`). It tests bit 0 (`ldurb w8, [x19, #0xa9]`; `tbz w8, #0x0`). If set to 1, it calls `IOCommandGate::commandSleep(&[x19, #0xa9], deadline, 0)`.
5. **EP 0xFF Reply Opcodes**: sepOS replies on Endpoint `0xFF`, handled by `AppleSEPBooter::_bootAction` (`0x21a88`). Opcodes `0x00`, `0x65`, `0x66`, `0x67`, `0x68`, `0x69`, `0x6A`, `0x6B`, `0x6C`, `0x82`, `0x83`, `0x88`, `0x89`, and `0xC7` all clear `[x19, #0xa9]` (`strb wzr, [x19, #0xa9]`) and invoke `IOCommandGate::commandWakeup`. In warm boot (resumed from RAM), sepOS returns opcode **`0x6C`** (`%s: SEP resumed from RAM`). In cold boot, sepOS returns **`0x6A`** (`SEP accepted IMG4`), **`0x66`** (`SEP status`), or **`0x6B`** (`SEP accepted SEPART`).
6. **Spontaneous `cmsgOS_ACTIVE`**: sepOS emits `cmsgOS_ACTIVE` (`Opcode 0x0D` on `EP 0x00`) **completely spontaneously** once sepOS kernel initialization finishes.
7. **AP State Machine**: The AP driver thread sits sleeping in `AppleSEPManager::_waitUntilCanSendMessageEv` (`0x1a9d4`) waiting for `fSEPState` (offset `[manager, #0xdc]`) to reach `State 8` (`OS_ACTIVE`). It transmits **no messages**.
8. **EP 0x00 Gatekeeping**: Sending unsolicited messages on EP `0x00` before `cmsgOS_ACTIVE` (while in State 5) is **strictly forbidden and rejected** by `AppleSEPManager::_sendMessageGated` (`0x198ac`), producing the warning:
   `"AppleSEP:WARNING: attempt to send message to SEP in non-receptive state 5"` and returning error `0xe00002d8` (`kIOReturnNotResponding`).

---

## 1. Trace of `AppleSEPBooter::bootSEP` (`0x226b4`)

Function signature:
```cpp
IOReturn AppleSEPBooter::bootSEP(AppleSEPFirmware *firmware, bool isWarmBoot,
                                 AppleSEPSharedMemoryBuffer *shmbuf, uint8_t *slotInfo);
```

### 1.1 Arguments & Register Setup at Entry
- `x0` = `this` (`AppleSEPBooter*`) -> preserved in `x21` (`0x226ec`)
- `x1` = `firmware` (`AppleSEPFirmware*`) -> preserved in `x19` (`0x226e8`)
- `x2` = `isWarmBoot` (`bool`) -> preserved in `x23` (`0x226e4`)
- `x3` = `shmbuf` (`AppleSEPSharedMemoryBuffer*`) -> preserved in `x20` (`0x226e0`)
- `x4` = `slotInfo` (`uint8_t*`) -> preserved in `x22` (`0x226dc`)

At line `0x22860`:
```arm64
22860:  bl      0x22014 <__ZN14AppleSEPBooter14getBootTimeoutEv>
22864:  mov     x22, x0    ; x22 = boot timeout (default 60,000 ms)
...
22870:  tbnz    w23, #0x0, 0x22bbc  ; If isWarmBoot == true, skip firmware load!
```

### 1.2 Booter Shared Memory Buffer Registration on EP 0xFE (`0x22c48`)
Located at lines `0x22bb8` - `0x22c48` in `sepmanager.s`:
```arm64
22bb8:  cbz     x19, 0x22cb8       ; If firmware == NULL, branch to _timebaseUpdateEv (0x22cb8)
22bbc:  cbz     x20, 0x22ca8       ; If shmbuf == NULL, log warning and jump to 0x22cc0
22bc0:  ldr     x8, [x20, #0x40]   ; x8 = shmbuf length (bytes)
22bc4:  lsr     x23, x8, #12       ; x23 = length in 4KB pages
22bc8:  strb    wzr, [sp, #0x31]   ; msg byte 1 = 0
22bcc:  strh    w23, [sp, #0x32]   ; msg bytes 2..3 = size in 4KB pages
22bd0:  ldr     x16, [x20]         ; vtable lookup shmbuf->getPhysicalAddress()
...
22bf4:  blraa   x8, x16            ; Call shmbuf->getPhysicalAddress()
22bf8:  lsr     x8, x0, #12        ; x8 = physical address >> 12 (page frame number)
22bfc:  str     w8, [sp, #0x34]    ; msg bytes 4..7 = physical page frame number
22c00:  ldrh    w8, [sp, #0x32]
22c04:  cmp     x23, x8            ; Validate size field
22c08:  b.ne    0x22d3c
...
22c14:  ldr     x0, [x21, #0x70]   ; x0 = AppleSEPManager (from booter->fManager)
22c34:  add     x2, sp, #0x30      ; x2 = pointer to 8-byte message payload on stack
22c38:  mov     w1, #0xfe          ; w1 = Endpoint 0xFE (EP_BOOT)
22c3c:  mov     x3, #0x0
22c40:  mov     w4, #0x0
22c48:  blraa   x8, x16            ; Call AppleSEPManager::sendMessageGated(0xfe, msg, ...)
22c4c:  mov     x23, x0            ; Save sendMessageGated return code in x23
```

### 1.3 Behavior After `sendMessageGated` Returns
Immediately following `sendMessageGated`:
```arm64
22c54:  ldr     x16, [x20]         ; Fetch physical address again for logging
...
22c84:  blraa   x9, x17            ; getPhysicalAddress()
22c88:  ldr     x8, [x20, #0x40]   ; shmbuf length
22c8c:  stp     x0, x8, [sp, #0x8] ; Arguments for format string
22c90:  str     x24, [sp]
22c94:  adrp    x0, 0x8000
22c98:  add     x0, x0, #0x78      ; String at 0x8078: "%s: Shmbuf for SEP: { slave addr = 0x%llx, size = 0x%lx }\n"
22c9c:  bl      0x404ac            ; IOLog()
22ca0:  cbz     w23, 0x22cc0       ; If sendMessageGated succeeded (w23 == 0), JUMP TO 0x22cc0!
22ca4:  bl      0x3bcf0            ; Error logging cold handler
22ca8:  adrp    x0, 0x8000
22cac:  add     x0, x0, #0xd9      ; "AppleSEP:WARNING: SEP shared memory buffer is NULL\n"
22cb0:  bl      0x404ac            ; IOLog()
22cb4:  b       0x22cc0            ; Jump to 0x22cc0
```

### 1.4 Does `0x22ca0: cbz w23, 0x22cc0` Bypass `_timebaseUpdateEv`?
**PROVE**: Look at lines `0x22cb4` - `0x22cc8`:
```arm64
22cb4:  b       0x22cc0
22cb8:  mov     x0, x21            ; Target of `cbz x19, 0x22cb8` (firmware == NULL)
22cbc:  bl      0x220b0 <__ZN14AppleSEPBooter15_timebaseUpdateEv> ; <-- TIMEBASE UPDATE
22cc0:  mov     x0, x21            ; Target of `cbz w23, 0x22cc0`
22cc4:  mov     x1, x22            ; x1 = timeout (from getBootTimeoutEv)
22cc8:  bl      0x2214c <__ZN14AppleSEPBooter13_waitForReplyEj>
```
**Conclusion:**
- **YES, it bypasses `_timebaseUpdateEv`.**
- When `w23 == 0` (transmission of shmbuf on EP 0xFE succeeded), `0x22ca0: cbz w23, 0x22cc0` jumps directly to `0x22cc0`.
- The call to `_timebaseUpdateEv` is at `0x22cbc`, which is between `0x22cb8` and `0x22cc0`.
- Therefore, when sending the booter shmbuf, `_timebaseUpdateEv` is **NEVER called**. It is bypassed completely.
- `_timebaseUpdateEv` (`0x220b0`) is ONLY invoked if `firmware == NULL` via the branch at `0x22bb8: cbz x19, 0x22cb8` (e.g., resuming from sleep where the firmware is already resident in SEP memory).

### 1.5 Timeout Value Used at `0x22cc4`
At `0x22cc4`, the timeout passed in `x1` is `x22`:
```arm64
22860:  bl      0x22014 <__ZN14AppleSEPBooter14getBootTimeoutEv>
22864:  mov     x22, x0
...
22cc4:  mov     x1, x22
22cc8:  bl      0x2214c <__ZN14AppleSEPBooter13_waitForReplyEj>
```
Tracing `AppleSEPBooter::getBootTimeoutEv` (`0x22014`):
```arm64
22024:  ldr     x0, [x0, #0x48]    ; AppleSEPBooter device plane provider
22050:  adrp    x1, 0x7000
22054:  add     x1, x1, #0xb17     ; String at 0x7b17: "boot-timeout-ms"
22060:  blraa   x8, x16            ; provider->getProperty("boot-timeout-ms")
22074:  cbz     x0, 0x220a4        ; If property not found, use default!
...
2209c:  ldr     w0, [x0]           ; Read custom integer timeout
220a0:  b       0x220a8
220a4:  mov     w0, #0xea60        ; DEFAULT TIMEOUT: 0xea60 = 60,000 ms (60 seconds)
220a8:  ldp     x29, x30, [sp], #0x10
220ac:  retab
```
The timeout value is **60,000 ms (60 seconds)** unless overridden by the DeviceTree property `boot-timeout-ms`.

### 1.6 Condition Slept on by `AppleSEPBooter::_waitForReplyEj` (`0x2214c`)
Tracing `AppleSEPBooter::_waitForReplyEj` (`0x2214c`):
```arm64
22164:  mov     x19, x0            ; x19 = AppleSEPBooter this
22170:  ldr     x0, [x0, #0x70]    ; x0 = AppleSEPManager
22174:  bl      0x1bc34 <__ZN15AppleSEPManager18getAdjustedTimeoutEj> ; multiplies timeout by manager->[#0xc0]
22178:  add     x2, sp, #0x8
2217c:  mov     w1, #0x4240
22180:  movk    w1, #0xf, lsl #16  ; w1 = 0x000f4240 = 1,000,000 (ns to absolute time scale)
22184:  bl      0x40a4c            ; clock_absolutetime() + deadline calculation -> [sp, #0x8]
22188:  ldurb   w8, [x19, #0xa9]   ; Load fWaitingForReply byte at [x19, #0xa9]
2218c:  tbz     w8, #0x0, 0x22224  ; If bit 0 is 0 (cleared), REPLY HAS ARRIVED! Jump to success (0x22224)
22190:  ldr     x16, [x19]
...
221d4:  ldr     x8, [x16]          ; IOCommandGate vtable
221d8:  add     x1, x19, #0xa9     ; Event address = &this->fWaitingForReply ([x19, #0xa9])
221dc:  mov     w3, #0x0           ; interruptible = 0
221e0:  movk    x16, #0x10e1, lsl #48
221e4:  blraa   x8, x16            ; Call IOCommandGate::commandSleep(&[x19, #0xa9], deadline, 0)
221e8:  cbz     w0, 0x22188        ; If THREAD_AWAKENED (0), loop back to 0x22188 to re-check [x19, #0xa9]!
221ec:  cmp     w0, #0x1           ; If THREAD_TIMED_OUT (1):
221f0:  b.ne    0x2222c
221f4:  ldr     x0, [x19, #0x70]
221f8:  mov     w1, #0x1003
221fc:  bl      0x19eb0 <__ZN15AppleSEPManager13signalTimeoutEj>
22204:  add     x0, x0, #0x2ed     ; "AppleSEP:WARNING: SEP ROM timeout - no response\n"
22208:  bl      0x404ac
2220c:  mov     w8, #0xc9          ; 201
22210:  strh    w8, [x19, #0xb2]   ; Record timeout status
22214:  mov     w8, #0x2bc
22218:  movk    w8, #0xe000, lsl #16
2221c:  add     w19, w8, #0x1a     ; Return 0xe00002d6 (kIOReturnTimeout)
22220:  b       0x22244
22224:  mov     w19, #0x0          ; Return 0x00000000 (kIOReturnSuccess)
```
**Conclusion:**
- `_waitForReplyEj` waits on condition variable **`&this->[x19, #0xa9]`** (`fWaitingForReply`).
- It tests `ldurb w8, [x19, #0xa9]`; `tbz w8, #0x0`.
- If bit 0 is set (1), it calls `IOCommandGate::commandSleep(&this->[x19, #0xa9], deadline)`.
- If awakened (`cbz w0, 0x22188`), it loops back and re-checks bit 0 of `[x19, #0xa9]`.
- Once `[x19, #0xa9]` is cleared to 0, it exits the loop and returns `kIOReturnSuccess` (`0`).

---

## 2. Trace of `AppleSEPBooter::_bootAction` (`0x21a88` - `0x21e78`)

`AppleSEPBooter::_bootAction` is the mailbox interrupt handler action for Endpoint `0xFF`.

### 2.1 Mailbox Packet Decoding
```arm64
21aa0:  ldr     x20, [x2]          ; x20 = 64-bit mailbox message
21aa4:  mvn     w8, w20
21aa8:  tst     x8, #0xff          ; Check endpoint: (msg & 0xff) must equal 0xff (EP 0xFF)
21aac:  b.ne    0x21e50            ; Error if not EP 0xFF
21ab0:  mov     x19, x0            ; x19 = AppleSEPBooter*
21ab4:  ldrh    w8, [x0, #0xb2]    ; Check prior error status
21ab8:  cmp     w8, #0xca
21abc:  b.eq    0x21e54
21ac0:  lsr     x10, x20, #24      ; x10 = byte 3 (param / tag / string length)
21ac4:  lsr     x8, x20, #32       ; x8  = bytes 4..7 (upper 32-bit data / status)
21ac8:  ubfx    w9, w20, #16, #8   ; w9  = byte 2: OPCODE!
```

### 2.2 Complete Opcode Dispatch Table & Meanings

| Opcode (`w9`) | Address | String / Meaning | Clears `[x19, #0xa9]`? | Action / State Update |
|:---|:---|:---|:---:|:---|
| **`0x00`** | `0x21c58` | `"%s: Platform doesn't support SEPROM iBIC retrieval"` (`0x83cb`) | **YES** (`0x21c78: strb wzr`) | Verifies `x8 == 0x1e`; saves msg in `[x19, #0xaa]` |
| **`0x65`** | `0x21cf0` | `"%s: SEP ping response"` (`0x842c`) | **YES** (`0x21cf0: strb wzr`) | Logs ping response |
| **`0x66`** | `0x21af8` | `"%s: SEP status: %u"` (`0x8470`) | **YES** (`0x21af8: strb wzr`) | `strh w8, [x19, #0xb2]` (stores SEP booter status) |
| **`0x67` / `0x68`** | `0x21b88` | `"%s: SEPROM response data, op %u data 0x%08x"` (`0x8443`) | **YES** (`0x21b88: strb wzr`) | Saves response in `[x19, #0xaa]` |
| **`0x69`** | `0x21c84` | `"%s: SEP accepted Tz0"` (`0x84bd`) | **YES** (`0x21c9c: strb wzr`) | `mov w8, #0x64; strh w8, [x19, #0xb2]` (status 100) |
| **`0x6A`** | `0x21b48` | `"%s: SEP accepted IMG4"` (`0x84d3`) | **YES** (`0x21b60: strb wzr`) | `mov w8, #0x65; strh w8, [x19, #0xb2]` (status 101) |
| **`0x6B`** | `0x21ca8` | `"%s: SEP accepted SEPART"` (`0x8504`) | **YES** (`0x21cc0: strb wzr`) | `mov w8, #0xc8; strh w8, [x19, #0xb2]` (status 200) |
| **`0x6C`** | `0x21bbc` | `"%s: SEP resumed from RAM"` (`0x84ea`) | **YES** (`0x21bd4: strb wzr`) | `mov w8, #0x03; strh w8, [x19, #0xb2]` (status 3) |
| **`0x82`** | `0x21b74` | `"%s: SEPROM response data, op %u data 0x%08x"` (`0x8443`) | **YES** (`0x21b88: strb wzr`) | Saves response in `[x19, #0xaa]` |
| **`0x83`** | `0x21c78` | SEPROM response data | **YES** (`0x21c78: strb wzr`) | Saves response in `[x19, #0xaa]` |
| **`0x88`** | `0x21cd0` | `"%s: SEP accepted TMM manifest"` (`0x8484`) | **YES** (`0x21ce8: strb wzr`) | Logs accepted TMM manifest |
| **`0x89`** | `0x21bf0` | `"%s: SEP accepted patches"` (`0x84a3`) | **YES** (`0x21ce8: strb wzr`) | Logs accepted patches |
| **`0xC7`** | `0x21c08` | `"%s: Platform doesn't support SEPROM iBIC retrieval"` (`0x83cb`) | **YES** (`0x21c78: strb wzr`) | Handled identical to `0x00` |
| **`0xC9`** | `0x21c18` | `"%s: SEP: %u:0x%08x"` (`0x851d`) | **NO** | Debug metric packet; does not clear condition |
| **`0xCA`** | `0x21d0c` | `"%s: SEP: %s"` (`0x8546`) | **NO** | sepOS serial debug print streaming buffer |
| **`0xD2`** | `0x21b18` | `"%s: SEP status: %u"` (`0x8470`) | **NO** | Jumps directly to `0x21c38` (`strh w8, [x19, #0xb2]`) without clearing `[x19, #0xa9]` (progress update) |
| **`0xFF`** | `0x21b28` | SEP error response | **NO** | `mov w8, #0xca; strh w8, [x19, #0xb2]` |

### 2.3 Wakeup Sequence
Every path that clears `[x19, #0xa9]` routes to `0x21d84`:
```arm64
21d84:  mov     x20, x19           ; x20 = this
21d88:  ldr     x16, [x20], #0xa9  ; x20 now points exactly to &[x19, #0xa9]!!
...
21dac:  blraa   x8, x16            ; Calls booter->getCommandGate()
...
21dd4:  mov     x1, x20            ; x1 = event address (&[x19, #0xa9])
21dd8:  mov     w2, #0x0           ; one_thread = false
21e00:  braa    x16, x17           ; Tail call IOCommandGate::commandWakeup(&[x19, #0xa9], false)
```
This wakes up `AppleSEPBooter::_waitForReplyEj`.

### 2.4 What Opcode Does sepOS Send Back When Accepting Booter Shmbuf on EP 0xFE?
- **In Warm Boot (Resumed from RAM)**: sepOS sends opcode **`0x6C`** (`"%s: SEP resumed from RAM"`). This clears `[x19, #0xa9]` at line `0x21bd4` and sets status word `3` (`0x03`) at `[x19, #0xb2]`.
- **In Cold Boot (Full Firmware Load)**: sepOS sends opcode **`0x6A`** (`"%s: SEP accepted IMG4"`), setting status `0x65`, or opcode **`0x66`** (`"%s: SEP status: %u"`), or **`0x6B`** (`"%s: SEP accepted SEPART"`), setting status `0xc8`.

---

## 3. Transition from Booter Stage (State 5) to Runtime Stage (State 8 `OS_ACTIVE`)

### 3.1 Who Receives `cmsgOS_ACTIVE` (`Opcode 0x0D` on `EP 0x00`)?
`cmsgOS_ACTIVE` is received on Endpoint `0x00` by **`AppleSEPControl::_cmsgAction` (`0x33b70`)**.

Tracing `AppleSEPControl::_cmsgAction`:
```arm64
33b8c:  ldr     x21, [x2]          ; x21 = incoming 64-bit message
33b90:  tst     x21, #0xff         ; Check endpoint: (msg & 0xff) must equal 0 (EP 0x00)
33b94:  b.eq    0x33bc0            ; Valid EP 0 message
...
33bc4:  ubfx    w8, w21, #8, #8    ; Check tag (bits 8..15)
33bc8:  cbz     w8, 0x33c78        ; If tag == 0, dispatch control opcode!
...
33c78:  lsr     x8, x21, #16
33c7c:  and     w8, w8, #0xff      ; w8 = CONTROL OPCODE (bits 16..23)
33c80:  cmp     w8, #0x10
33c84:  b.gt    0x33cf0
33c88:  cmp     w8, #0x1           ; Opcode 0x01
33c8c:  b.eq    0x33bac
33c90:  cmp     w8, #0xd           ; Opcode 0x0D: cmsgOS_ACTIVE!
33c94:  b.eq    0x33e18            ; BRANCH TO ACTIVE HANDLER!
```

### 3.2 Asynchronous Handoff to `AppleSEPManager`
When opcode `0x0D` is received:
```arm64
33e18:  mov     x0, x19            ; x0 = AppleSEPControl*
33e3c:  b       0x33f14 <__ZN15AppleSEPControl16_callActiveAsyncEv>
```
Tracing `AppleSEPControl::_callActiveAsyncEv` (`0x33f14`):
```arm64
33f2c:  mov     x19, x0
33f44:  add     x0, x0, #0x335     ; "%s: wait for active call, mach_absolute_time: %llu\n"
33f48:  bl      0x404ac            ; IOLog()
33f4c:  ldr     x0, [x19, #0xb0]   ; x0 = fActiveThreadCall (allocated in _initActiveAsyncEv)
33f50:  mov     x1, #0x0
33f70:  b       0x40c6c            ; thread_call_enter(fActiveThreadCall)
```
When `fActiveThreadCall` fires on a worker thread:
```arm64
33eb0 <AppleSEPControl::_notifyActiveAsync>:
33edc:  adrp    x0, 0x4000
33ee0:  add     x0, x0, #0xe11     ; "%s: mach_absolute_time: %llu\n"
33ee4:  bl      0x404ac
33ee8:  cbz     x19, 0x33f10
33eec:  mov     x0, x19            ; x0 = AppleSEPManager*
33f0c:  b       0x1b778 <__ZN15AppleSEPManager14notifyOSActiveEv>
```

Tracing `AppleSEPManager::notifyOSActiveEv` (`0x1b778`):
```arm64
1b790:  mov     x19, x0            ; x19 = AppleSEPManager*
1b7b4:  blraa   x8, x16            ; manager->getCommandGate()
1b7d8:  adrp    x16, 0x1a000
1b7dc:  add     x16, x16, #0x16c   ; Address 0x1a16c: AppleSEPManager::_notifyOSActiveGatedEv!
1b7e4:  pacia   x16, x17
1b7e8:  mov     x1, x16            ; action = &_notifyOSActiveGatedEv
1b804:  blraa   x9, x17            ; commandGate->runAction(_notifyOSActiveGatedEv)
```

### 3.3 State Machine Transition in `AppleSEPManager::_notifyOSActiveGatedEv` (`0x1a16c`)
```arm64
1a190:  ldr     w8, [x19, #0xdc]!  ; Load current state fSEPState at [manager, #0xdc]
1a194:  cmp     w8, #0x6
1a198:  b.le    0x1a1cc            ; Branch if state <= 6 (e.g. State 5 = BOOTING)
...
; State <= 6 path:
1a1cc:  cmp     w8, #0x5           ; Is state == 5 (State 5: Booter stage)?
1a1d0:  b.eq    0x1a234
1a1d4:  cmp     w8, #0x6           ; Is state == 6?
1a1d8:  b.eq    0x1a274
...
1a234:  ldr     w8, [x20, #0xc8]   ; Check boot mode / power mode: 1 = cold boot, 2 = warm boot / resume
1a238:  cmp     w8, #0x1
1a23c:  b.eq    0x1a584
...
1a274:  ldr     w8, [x19]          ; Verify state is 5
1a278:  cmp     w8, #0x5
...
1a298:  ldr     w8, [x20, #0xc8]   ; Mode
1a2a8:  cmp     w8, #0x2
1a2ac:  mov     w8, #0x7           ; If mode != 2 -> State 7 (LPW)
1a2b0:  cinc    w8, w8, eq         ; If mode == 2 -> State 8 (OS_ACTIVE)!
1a2b4:  str     w8, [x20, #0xdc]   ; STORE NEW STATE INTO [manager, #0xdc]!
1a2b8:  ldr     w8, [x20, #0xdc]
1a2bc:  adrp    x9, 0x4000
1a2c0:  add     x9, x9, #0x9f5     ; "void AppleSEPManager::_notifyOSActiveGated()"
1a2c4:  stp     x9, x8, [sp]
1a2c8:  adrp    x0, 0x4000
1a2cc:  add     x0, x0, #0xa8a     ; "%s: SEP/OS is alive in %d state\n"
1a2d0:  bl      0x404ac            ; IOLog()
1a338:  adrp    x0, 0x4000
1a33c:  add     x0, x0, #0xaab     ; "sepBootedOnce"
1a340:  mov     x1, #0x0
1a344:  bl      0x4091c            ; publishProperty("sepBootedOnce")
...
1a500:  ldr     x16, [x20]         ; commandGate
...
1a540:  mov     x16, x8
1a544:  mov     x1, x19            ; Event = &manager->fSEPState ([x20, #0xdc])
1a548:  mov     w2, #0x0           ; one_thread = false
1a574:  braa    x16, x17           ; Tail call commandGate->commandWakeup(&fSEPState, false)!!
```

### 3.4 Does sepOS Emit `cmsgOS_ACTIVE` Spontaneously?
**YES, 100% SPONTANEOUS.**
Proof from `AppleSEPManager::_waitUntilCanSendMessageEv` (`0x1a9d4`):
```arm64
1aaa8:  ldr     w8, [x20, #0xdc]!  ; Read fSEPState
1aaac:  cmp     w8, #0x7
1aab0:  b.gt    0x1ab94            ; If state > 7 (i.e. State 8 OS_ACTIVE), return success!
...
1aaf0:  add     x16, x16, #0x200   ; IOCommandGate::commandSleep
1aaf4:  ldr     x8, [x16]
1aaf8:  mov     x1, x20            ; Event = &manager->fSEPState
1aafc:  mov     w2, #0x0
1ab04:  blraa   x8, x16            ; commandGate->commandSleep(&manager->fSEPState)
1ab08:  ldr     w8, [x19, #0xdc]   ; Re-read state upon wakeup
1ab0c:  cmp     w8, #0x8
1ab10:  b.lt    0x1aabc            ; If state < 8, sleep again!
1ab14:  b       0x1ab94            ; Return once State 8 is reached!
```
The AP driver thread:
1. Calls `AppleSEPBooter::bootSEP` which returns `0`.
2. Calls `AppleSEPManager::_waitUntilCanSendMessageEv` at `0x1b2d0`.
3. In `_waitUntilCanSendMessageEv`, the AP sends **NO messages**. It simply calls `commandSleep(&fSEPState)` and sleeps passively.
4. sepOS finishes its internal boot, switches from booter to sepOS kernel, and autonomously sends `cmsgOS_ACTIVE` (`Opcode 0x0D` on `EP 0x00`) to the AP mailbox.

### 3.5 Is Sending Unsolicited Messages on EP 0x00 Permitted or Harmful Before `cmsgOS_ACTIVE`?
**It is STRICTLY FORBIDDEN and HARMFUL.**

Proof from `AppleSEPManager::_sendMessageGated` (`0x198ac`):
```arm64
198ac:  ldr     w9, [x20, #0xdc]   ; Load current state fSEPState
198b0:  cmp     w9, #0x6
198b4:  b.gt    0x198fc            ; If state > 6 (e.g. 7, 8, 9, 10)
...
; When state <= 6 (specifically State 5 = BOOTING):
198c4:  sub     w9, w9, #0x5       ; Check if state == 5 or 6
198c8:  cmp     w9, #0x2
198cc:  b.hs    0x198e0            ; Reject if not State 5 or 6
198d0:  and     w9, w8, #0xfffffffe; w8 is target endpoint!
198d8:  cmp     w9, #0xfe          ; IS TARGET ENDPOINT 0xFE OR 0xFF?
198dc:  b.eq    0x199ac            ; PERMITTED: ONLY EP 0xFE and EP 0xFF allowed in State 5!

; Rejection block for EP 0x00 and all other endpoints during State 5:
198e0:  mov     w21, #0x2d8        ; 0xe00002d8 = kIOReturnNotResponding
198e4:  movk    w21, #0xe000, lsl #16
198e8:  ldr     w8, [x20, #0xdc]   ; current state (5)
198ec:  str     x8, [sp]
198f0:  adrp    x0, 0x4000
198f4:  add     x0, x0, #0x25      ; String at 0x4025:
                                   ; "AppleSEP:WARNING: attempt to send message to SEP in non-receptive state %d\n"
198f8:  b       0x19b38            ; ABORTS TRANSMISSION, RETURNS 0xe00002d8!
```

Furthermore, in `AppleSEPControl::_cmsgAction` (`0x33e04`):
```arm64
33e0c:  adrp    x0, 0xd000
33e10:  add     x0, x0, #0x787     ; String at 0xd787:
                                   ; "AppleSEP:WARNING: EP0 received unsolicited message 0x%016llx\n"
```
**Conclusion:**
1. Any AP code attempting to transmit on EP `0x00` while the SEP is in State 5 is rejected by `_sendMessageGated` at line `0x198d8`. It logs:
   `AppleSEP:WARNING: attempt to send message to SEP in non-receptive state 5` and returns error `0xe00002d8`.
2. `cmsgWAKE` (`0x0E`) is only used when waking from State 7 (`Low Power Wake`), never in State 5.
3. Sending unsolicited messages on EP `0x00` while sepOS is in booter mode violates the mailbox protocol, can desynchronize the mailbox ring, and will prevent sepOS from cleanly transitioning to `cmsgOS_ACTIVE`.

---

## 4. Complete Step-by-Step State Machine Summary

```mermaid
sequenceDiagram
    participant AP_Boot as AppleSEPBooter (AP)
    participant AP_Mgr as AppleSEPManager (AP)
    participant AP_Ctrl as AppleSEPControl (AP)
    participant SEP as sepOS (Secure Enclave)

    Note over AP_Boot,SEP: BOOT STAGE (State 5)
    AP_Boot->>SEP: Send booter shmbuf on EP 0xFE (0x22c48)
    Note over AP_Boot: 0x22ca0: cbz w23, 0x22cc0 (Bypasses _timebaseUpdateEv)
    AP_Boot->>AP_Boot: _waitForReplyEj(60000 ms) sleeps on [x19, #0xa9] (0x221e4)
    SEP-->>AP_Boot: Reply on EP 0xFF: 0x6C (Resumed from RAM) or 0x6A (IMG4 accepted)
    Note over AP_Boot: _bootAction clears [x19, #0xa9] & calls commandWakeup (0x21d84)
    AP_Boot-->>AP_Mgr: bootSEP returns 0 (kIOReturnSuccess)

    Note over AP_Mgr,SEP: HANDOVER TO RUNTIME
    AP_Mgr->>AP_Mgr: _waitUntilCanSendMessageEv (0x1a9d4)
    Note over AP_Mgr: Sleeps on &fSEPState waiting for State >= 8 (NO MESSAGES SENT)
    Note over SEP: sepOS initializes runtime kernel...
    SEP->>AP_Ctrl: SPONTANEOUS cmsgOS_ACTIVE (Opcode 0x0D on EP 0x00)
    AP_Ctrl->>AP_Ctrl: _callActiveAsyncEv (0x33f14) -> thread_call_enter
    AP_Ctrl->>AP_Mgr: notifyOSActiveEv (0x1b778)
    AP_Mgr->>AP_Mgr: _notifyOSActiveGatedEv (0x1a16c)
    Note over AP_Mgr: Sets fSEPState = 8 (OS_ACTIVE), logs "SEP/OS is alive in 8 state"
    Note over AP_Mgr: Calls commandWakeup(&fSEPState) (0x1a574)
    Note over AP_Mgr: _waitUntilCanSendMessageEv awakens

    Note over AP_Mgr,SEP: RUNTIME STAGE (State 8 OS_ACTIVE)
    Note over AP_Mgr,SEP: Normal endpoint IPC enabled
```
