Good diagnostic work — you've actually narrowed this down well. Here's what the evidence points to, ranked by likelihood:

**1. Most likely: you're re-provisioning a shmbuf SEP already has from iBoot**

The smoking gun is in your own ring buffer dump: slots [00]-[01] contain iBoot's `IMG4`/`TRNG` messages on **EP=0xFF**, sent before your driver ever touched the mailbox. That means iBoot already ran its own SEP handshake and shared-memory negotiation during cold boot — SEP is coming up "WARM_IBOOT," not cold. Real macOS's `AppleSEPManager` on a warm-attach path likely doesn't reformat and re-register a brand-new shmbuf at a new IOVA — it either reuses the region iBoot already established, or sends a much lighter "resume/attach" message referencing that existing state.

Your driver allocates a fresh DART buffer and sends a *new* PFN (`0x5b4`) on EP=0xFE as if this were a cold provisioning. SEP dequeuing it (RPTR advancing) doesn't mean it validated and accepted it — mailbox dequeue and firmware-level acceptance are different layers. It's very plausible SEP silently drops a second/mismatched EP=0xFE registration because it thinks memory is already configured, which is exactly consistent with "consumes but never writes to shmbuf, never replies."

→ Try to find where iBoot's own shmbuf IOVA/PFN is recorded (check `iBoot` device tree properties like `sep-shmbuf` or similar under `/proc/device-tree`, or dmesg from very early boot) instead of assuming you should allocate your own.

**2. The preset-0 bug you found is real and worth fixing regardless**

`sep_format_shared_memory` not updating `shm_total_size` for preset 0 means your 28-page/5-channel test never actually ran — you were still sending 20 pages under a 5-channel label. That's an independent bug; fix it before drawing conclusions about channel count either way, since right now you have no real data on whether 28 pages matters.

**3. Rule out a doorbell/interrupt gap**

RPTR advancing "just enough" every time you happen to poll is a little suspicious — confirm RPTR is advancing asynchronously (e.g., log it from a timer/IRQ context, not only when you read status right after a send). If RPTR only ever moves when *you* read the register, you may be reading a stale/latched value rather than proof SEP's firmware is actually running its dequeue loop. Also verify you're writing whatever doorbell/IRQ-kick register accompanies a mailbox write — some Apple mailbox IP requires an explicit register write beyond just updating WPTR to actually signal the other side.

**4. Drop the DART physical page-table poking**

`strict_devmem` blocking you is expected and not fixable from userspace safely. If you need to confirm the IOVA mapping, add a debug print inside the in-kernel `apple-dart` driver's `map`/`iommu_map` call instead — you'll get the real PTE state without fighting kernel memory protections.

**5. cmsgWAKE/cmsgPING are probably inert, as you suspected**

Your own disassembly read of `_initActiveAsync` is correct — it just arms a `thread_call` for the async completion, it doesn't transmit anything. `cmsgOS_ACTIVE` is SEP-initiated once *it* considers itself ready. So those two messages are very likely just extra noise SEP acknowledges (dequeues) without acting on — deprioritize them in your debugging.

**Suggested next step order:** fix the preset-0 bug → check whether iBoot already registered a shmbuf and what IOVA it used → if so, try a lightweight "attach to existing" message instead of a fresh EP=0xFE registration → only then revisit page/channel count as a variable.
