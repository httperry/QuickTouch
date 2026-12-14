"# Reverse-Engineering Ground Truth: Shared Memory Channel Templates, Descriptor Layouts & Diagnostic Logging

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
Located in Page 0 (`0x0000` â `0x3FFF`):

| Index | Offset | FourCC String | Hex Tag (`uint32_t`) | Byte Order | Declared Size | Channel Buffer Offset |
|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **0** | `+0x00` | `'CINP'` | `0x504E4943` | `43 49 4E 50` | `0x00008000` (32 KB) | `0x00004000` |
| **1** | `+0x10` | `'FLAG'` | `0x47414C46` | `46 4C 41 47` | `0x00004000` (16 KB) | `0x0000C000` |
| **2** | `+0x20` | `'ALPO'` | `0x414C504F` | `4F 50 4C 41` | 
<truncated 8094 bytes>