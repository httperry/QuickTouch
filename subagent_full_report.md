# Reverse-Engineering Ground Truth: Shared Memory Channel Templates, Descriptor Layouts & Diagnostic Logging

**Recipient**: Parent Agent  
**Analysis Target**: macOS ARM64e Kernelcache (`/home/httperry/kernel.kc`) & `/home/httperry/QuickTouch/kernel_decompiled/`  
**Components**: `AppleSEPManager`, `AppleSEPSharedMemoryBuffer`, `AppleSEPPanicBuffer`, `AppleSEPBooter`, `AppleSEPControl`

---

## 1. Shared Memory Channel Descriptor Table (Offset 0x0000)

### 1.1 `struct ChannelEntry` Layout & Sizing
Disassembly from `AppleSEPSharedMemoryBuffer::createWithOwnerChannelsAndMapper` (`0xfffffe00099b03b8`):
```armasm
0xfffffe00099b0468: add   x10, x21, #4        ; x10 = &entries[i].size
0xfffffe00099b0470: stur  x23, [x10, #4]      ; entries[i].offset (+0x08) = current_offset
0xfffffe00099b0474: ldr   w12, [x10]          ; w12 = entries[i].size (+0x04)
0xfffffe00099b0478: add   w12, w8, w12        ; size += 0x3fff
0xfffffe00099b047c: and   w12, w12, w9        ; size &= ~0x3fff (16KB page alignment)
0xfffffe00099b0480: str   w12, [x10], #0x10   ; entries[i].size = aligned_size, x10 += 16
```

**Bit-for-bit C Struct Definition**:
```c
struct ChannelEntry {
    uint32_t tag;    /* +0x00: FourCC Tag in LE (e.g. 0x504E4943 for 'CINP') */
    uint32_t size;   /* +0x04: Channel capacity (rounded up to 16KB / 0x4000) */
    uint64_t offset; /* +0x08: Absolute byte offset within the DART buffer   */
} __attribute__((packed)); /* Total size = 16 bytes (0x10) */
```

### 1.2 Retail 5-Channel Memory Layout (28 Pages / 0x1c000 Bytes = 112 KB)
Located in Page 0 (`0x0000` – `0x3FFF`):

| Index | Offset | FourCC String | Hex Tag (`uint32_t`) | Byte Order | Declared Size | Channel Buffer Offset |
|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **0** | `+0x00` | `'CINP'` | `0x504E4943` | `43 49 4E 50` | `0x00008000` (32 KB) | `0x00004000` |
| **1** | `+0x10` | `'FLAG'` | `0x47414C46` | `46 4C 41 47` | `0x00004000` (16 KB) | `0x0000C000` |
| **2** | `+0x20` | `'ALPO'` | `0x414C504F` | `4F 50 4C 41` | `0x00004000` (16 KB) | `0x00010000` |
| **3** | `+0x30` | `'IPIS'` | `0x53495049` | `49 50 49 53` | `0x00004000` (16 KB) | `0x00014000` |
| **4** | `+0x40` | `'SCOT'` | `0x53434F54` | `54 4F 43 53` | `0x00004000` (16 KB) | `0x00018000` |
| **5** | `+0x50` | `null`   | `0x00000000` | `00 00 00 00` | `0x00000000`         | `0x00000000` |

*Sentinel Entry*: Written by `createWithOwnerChannelsAndMapper` (`0xfffffe00099b05c0`: `str q0, [x8, w20, sxtw #4]`) as 16 consecutive zero bytes (`0x00`).

---

## 2. Channel Payload Specifications & Header Templates

### 2.1 Channel 0: `CINP` (`+0x04000`, 32 KB) — Panic Buffer & Boot Stage
* **Owner**: `AppleSEPPanicBuffer::initWithOwner` (`0xfffffe00099b1328`).
* **Header Write Disassembly** (`AppleSEPPanicBuffer::_updateBufferEv` @ `0xfffffe00099b1390`):
  ```armasm
  0xfffffe00099b13a8: ldr   w1, [x19, #0x1c]   ; channel index 0
  0xfffffe00099b13ac: bl    #0xfffffe00099b0658 ; getChannelBufferVirtualAddress
  0xfffffe00099b13b8: mov   w8, #1
  0xfffffe00099b13bc: strb  w8, [x0]            ; WRITES BYTE 0x01 AT OFFSET +0x00!
  ```
* **Format**:
  - Byte `+0x00`: `bootStage = 1` (`uint8_t = 0x01` / `uint32_t = 0x00000001`).
  - Bytes `+0x01`..`+0x7FFF`: Zeroed. During boot, sepOS updates this byte; if sepOS panics, it writes a panic code (`> 0x1F`, verified by `AppleSEPPanicBuffer::isPanickedEv` @ `0xfffffe00099b1418: cmp w8, #0x1f`).

### 2.2 Channel 1: `FLAG` (`+0x0C000`, 16 KB) — xART Configuration Flags
* **Owner**: `AppleSEPManager::_loadFlagData` (`0xfffffe00099b4010`).
* **Disassembly**:
  ```armasm
  0xfffffe00099b40b4: mov   w8, #0x5254
  0xfffffe00099b40b8: movk  w8, #0x7841, lsl #16 ; w8 = 0x78415254 ('xART')
  0xfffffe00099b40bc: stp   w8, w21, [x20]       ; [magic, prop_flag]
  0xfffffe00099b4100: mov   w8, #0x20
  0xfffffe00099b4104: str   w8, [x0]             ; Length = 0x20 (32 bytes) at +0x00
  0xfffffe00099b4108: ldp   q0, q1, [x20]        ; loads magic + prop + flags
  0xfffffe00099b411c: stur  q0, [x0, #4]         ; writes at +0x04
  ```
* **Format**:
  - `+0x00` (`uint32_t`): `0x00000020` (Payload length = 32 bytes).
  - `+0x04` (`uint32_t`): `0x78415254` (`'xART'`).
  - `+0x08` (`uint32_t`): `0x00000000` (xART enabled boolean; `0` when disabled).
  - `+0x0C`..`+0x23`: Initial flags words (24 zero bytes).

### 2.3 Channels 2 & 3: `ALPO` (`+0x10000`) & `IPIS` (`+0x14000`) — Manifest Channels
* **Owner**: `AppleSEPManager::_loadChannelObjectData` (`0xfffffe00099b3ec8`).
* **Disassembly**:
  ```armasm
  0xfffffe00099b3f54: ldr   w8, [x23, #0x10]    ; manifest length
  0xfffffe00099b3f58: str   w8, [x0], #4        ; WRITES 32-BIT LENGTH PREFIX AT +0x00
  0xfffffe00099b3f5c: ldr   x1, [x24, #8]       ; manifest data pointer
  0xfffffe00099b3f60: ldr   w2, [x23, #0x10]    ; length
  0xfffffe00099b3f64: bl    #0xfffffe0008408a10 ; memcpy(dest + 4, src, len)
  ```
* **Format**:
  - `+0x00` (`uint32_t`): `manifest_length` (e.g., `sizeof(LocalPolicy)` or `sizeof(iBootManifest)`).
  - `+0x04`..`+(4 + manifest_length)`: Raw `img4` / `im4m` ASN.1 DER container bytes.

### 2.4 Channel 4: `SCOT` (`+0x18000`, 16 KB) — Secure Context Scratchpad
* **Owner**: `AppleSEPManager::_loadChannelObjectEntries` (`0xfffffe00099b3cc0`).
* **Source String**: Constant string literal at `0xfffffe00074ad660`: `"This is my wonderful test data!\0"`.
* **Disassembly**:
  ```armasm
  0xfffffe00099b3cf8: str   x27, [x28, #8]      ; x27 = &"This is my wonderful test data!\0"
  0xfffffe00099b3cfc: mov   w8, #0x20           ; length = 32
  0xfffffe00099b3d00: str   w8, [x28, #0x10]
  ```
* **Format**:
  - `+0x00` (`uint32_t`): `0x00000020` (32 bytes).
  - `+0x04`..`+0x23` (32 bytes ASCII): `"This is my wonderful test data!\0"`.

---

## 3. macOS Diagnostic & Verbose Logging Reference

Replicate these exact checks and messages in the Linux driver to enable multi-level diagnostic tracing:

### Level 1: Booter Handshake Logs (`AppleSEPBooter`)
* `AppleSEPBooter::bootSEP: %s: SEP booting`
* `AppleSEPBooter::bootSEP: %s: Shmbuf for SEP: { slave addr = 0x%llx, size = 0x%lx }`
* `AppleSEPBooter::_bootAction: %s: SEP status: %u` (Opcode `0x66`, expected status = `1` then `2`)
* `AppleSEPBooter::_bootAction: %s: SEP accepted Tz0` (Opcode `0x69`)
* `AppleSEPBooter::_bootAction: %s: SEP accepted IMG4` (Opcode `0x6A`)
* `AppleSEPBooter::_bootAction: %s: SEP resumed from RAM` (Opcode `0x6A` on warm boot)
* **Error Logs**:
  - `AppleSEP:WARNING: SEP ROM timeout - no response` (Fires if command gate sleep expires after 50ms)
  - `AppleSEP:WARNING: SEP shared memory buffer is NULL`
  - `AppleSEP:WARNING: unexpected wakeup reason 0x%x`
  - `"SEP Boot Failure: ROM failed to ack %s %s: 0x%x"`

### Level 2: Shared Memory & Channel Logs (`AppleSEPManager`)
* `AppleSEPManager::_loadFlagData`: Injects `xART` enabled/disabled flag into `FLAG` channel.
* `AppleSEPManager::_sendMessageGated`:
  - `AppleSEP:WARNING: attempt to send message to SEP in non-receptive state %d`
  - `AppleSEP:WARNING: attempt to send message to SEP while in Low Power Wake`
  - `AppleSEP:WARNING: failed to allocate %u bytes of SEP-visible memory`

### Level 3: Control Endpoint 0x00 Event Dispatch (`AppleSEPControl::_cmsgAction`)
* `AppleSEPControl::_cmsgAction: %s: SEP info: 0x%x` (Received with `cmsgOS_ACTIVE`)
* `AppleSEPManager::_notifyOSActiveGated: %s: SEP/OS is alive in %d state` (Transitions manager to State 8)
* **Error Logs**:
  - `AppleSEP:WARNING: EP0 received message for endpoint %u` (Triggered if `msg0[7:0] != 0x00`)
  - `AppleSEP:WARNING: EP0 received unsolicited message 0x%016llx` (Triggered if unhandled unsolicited message received)
  - `AppleSEP:WARNING: EP0 received message for invalid tag %u`
  - `AppleSEP:WARNING: EP0 received message for inactive tag %u`

---

## 4. Complete Reference Template Generator in C

```c
#define SEP_SHM_TOTAL_SIZE      0x1c000     /* 28 pages = 112 KB */
#define SEP_CHANNEL_COUNT       5

struct sep_channel_entry {
    u32 tag;
    u32 size;
    u64 offset;
} __attribute__((packed));

void sep_format_retail_5channel_shmbuf(void *vaddr, u64 slave_addr)
{
    struct sep_channel_entry *table = (struct sep_channel_entry *)vaddr;
    u8 *buf = (u8 *)vaddr;

    /* 1. Clear full 112 KB buffer */
    memset(vaddr, 0, SEP_SHM_TOTAL_SIZE);

    /* 2. Format Descriptor Table at Offset 0x0000 */
    table[0].tag    = 0x504E4943; /* 'CINP' */
    table[0].size   = 0x00008000; /* 32 KB */
    table[0].offset = 0x00004000;

    table[1].tag    = 0x47414C46; /* 'FLAG' */
    table[1].size   = 0x00004000; /* 16 KB */
    table[1].offset = 0x0000C000;

    table[2].tag    = 0x414C504F; /* 'ALPO' */
    table[2].size   = 0x00004000; /* 16 KB */
    table[2].offset = 0x00010000;

    table[3].tag    = 0x53495049; /* 'IPIS' */
    table[3].size   = 0x00004000; /* 16 KB */
    table[3].offset = 0x00014000;

    table[4].tag    = 0x53434F54; /* 'SCOT' */
    table[4].size   = 0x00004000; /* 16 KB */
    table[4].offset = 0x00018000;

    /* Sentinel terminator */
    table[5].tag    = 0;
    table[5].size   = 0;
    table[5].offset = 0;

    /* 3. CINP Channel Payload (+0x4000): Boot stage = 1 */
    buf[0x4000] = 0x01;

    /* 4. FLAG Channel Payload (+0xC000): Length 0x20, 'xART' */
    *(u32 *)(buf + 0xC000) = 0x00000020;
    *(u32 *)(buf + 0xC004) = 0x78415254; /* 'xART' */
    *(u32 *)(buf + 0xC008) = 0x00000000; /* xART disabled */

    /* 5. ALPO Channel (+0x10000): Length prefix + LocalPolicy */
    *(u32 *)(buf + 0x10000) = ASAHI_LPOL_LEN;
    memcpy(buf + 0x10004, asahi_lpol_img4, ASAHI_LPOL_LEN);

    /* 6. IPIS Channel (+0x14000): Length prefix + iBoot manifest */
    *(u32 *)(buf + 0x14000) = ASAHI_IBOT_LEN;
    memcpy(buf + 0x14004, asahi_ibot_im4m, ASAHI_IBOT_LEN);

    /* 7. SCOT Channel (+0x18000): Length 0x20 + Test String */
    *(u32 *)(buf + 0x18000) = 0x00000020;
    memcpy(buf + 0x18004, "This is my wonderful test data!\0", 32);
}
```