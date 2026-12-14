#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/dma-mapping.h>
#include <linux/firmware.h>
#include <linux/soc/apple/mailbox.h>

#include <linux/mod_devicetable.h>

#include <linux/completion.h>
#include <linux/workqueue.h>
#include <linux/of.h>
#include <linux/of_platform.h>
#include <linux/of_device.h>
#include <linux/pm_runtime.h>
#include <linux/pm_domain.h>
#include <linux/io.h>
#include <linux/delay.h>
#include <linux/reset.h>

#define DRIVER_NAME "apple_touchid2"

/* Endpoint Identifiers (Verified from XNU AppleSEPManager / AppleSEPControl) */
#define EP_CONTROL   0x00 /* AppleSEPControl ('cntl'): DMA, Sleep/Wake, OS_ACTIVE */
#define EP_MESA      0x04 /* AppleMesaSEPDriver ('mesa'): Touch ID Sensor */
#define EP_DISCOVERY 0xFD /* AppleSEPDiscovery ('disc'): Endpoint Discovery */
#define EP_BOOT_FAST 0xFE /* AppleSEPBooter Fast Path ('boot'): Shmbuf & Timebase */
#define EP_BOOT_ROM  0xFF /* AppleSEPBooter Boot ROM ('rom '): Cold Boot, TZ0, IMG4 */
#define EP_BOOT      EP_BOOT_ROM
#define EP_BOOT_ALT  EP_BOOT_ROM
#define EP_CTRL_ALT  EP_BOOT_FAST

/* SEPROM Opcodes (msg0[23:16]) */
#define OP_BOOT_STATUS        0x02
#define OP_BOOT_NONCE_SIZE    0x03
#define OP_BOOT_NONCE_CHUNK   0x04
#define OP_BOOT_TZ0           0x05
#define OP_BOOT_IMG4          0x06
#define OP_BOOT_GETRAND       0x10
#define OP_BOOT_IBIC_KCV      0x1E
#define OP_BOOT_IBIC_CHUNK    0x1F
#define OP_BOOT_TMM_MANIFEST  0x24
#define OP_BOOT_PATCHES       0x25

/* SEPROM Reply Opcodes (verified in XNU AppleSEPBooter) */
#define OP_REPLY_STATUS             0x66
#define OP_REPLY_NONCE_SIZE         0x67
#define OP_REPLY_NONCE_CHUNK        0x68
#define OP_REPLY_TZ0                0x69
#define OP_REPLY_IMG4               0x6A
#define OP_REPLY_GETRAND            0x74
#define OP_REPLY_IBIC_KCV           0x82
#define OP_REPLY_IBIC_CHUNK         0x83
#define OP_REPLY_TMM_MANIFEST       0x88
#define OP_REPLY_PATCHES            0x89

/* Runtime Control Opcodes (Endpoint 0x00 / 0xFE) */
#define OP_CONTROL_OS_ACTIVE        0x0D
#define OP_CONTROL_OS_ACTIVE_SYNC   0x11
#define OP_CONTROL_ACK              0x12
#define OP_CONTROL_SEP_INFO         0x29

/* Shared Memory Channel Entry (16 bytes, matching XNU AppleSEPSharedMemoryBuffer) */
struct apple_sep_channel_entry {
	u32 tag;     /* FourCC: 'SCOT', 'CONS', 'BDUG', 'TRAC' */
	u32 size;    /* Channel buffer size in bytes */
	u64 offset;  /* Offset from buffer base */
} __attribute__((packed));

#define SEP_TAG_ALPO 0x414C504F /* 'ALPO' Low-power output log ('lpol') */
#define SEP_TAG_SIPI 0x53495049 /* 'SIPI' iBoot log ('ibot') */
#define SEP_TAG_SCOT 0x53434F54 /* 'SCOT' Master Table Header */
#define SEP_TAG_NULL 0x6E756C6C /* 'null' Sentinel Terminator */

/* Mesa Touch ID Opcodes (Endpoint 0x04) */
#define OP_SBIO_INIT                0x73
#define SBIO_INIT_PAYLOAD           0x00000007

/* Message Packing Macro (Format A: Byte 0 = Endpoint, Byte 1 = Tag, Byte 2 = Opcode, Byte 3 = Param, Bits 63:32 = Payload) */
#define FORMAT_A_MSG(payload, param, opcode, tag, ep) \
	((((u64)(payload) & 0xFFFFFFFFULL) << 32) | \
	 (((u64)(param)   & 0xFFULL)       << 24) | \
	 (((u64)(opcode)  & 0xFFULL)       << 16) | \
	 (((u64)(tag)     & 0xFFULL)       << 8)  | \
	 (((u64)(ep)      & 0xFFULL)))

#define FORMAT_MSG(payload, param, opcode, tag, ep) \
	FORMAT_A_MSG(payload, param, opcode, tag, ep)

/* Device context for the volatile module */
struct apple_touchid2_device {
	struct device *dev;
	struct reset_control *rstc;
	
	/* 1. Asahi-specific Mailbox Hooks */
	struct apple_mbox *mbox;

	/* 2. DART IOMMU Shared Memory (Phase 2) */
	void *dma_vaddr;
	dma_addr_t dma_handle;
	size_t dma_size;
	
	/* 3. Firmware loading state (Physical contiguous memory for SEPROM Phase 1) */
	void *sepos_vaddr;
	phys_addr_t sepos_phys;
	size_t sepos_size;
	
	/* State tracking */
	bool img4_accepted;
	bool os_active;
	bool mesa_ready;

	/* Mailbox synchronization */
	spinlock_t lock;
	struct completion rom_ack;
	struct completion os_active_barrier;
	struct completion mesa_ack;
	u8 expected_opcode;
	u8 last_reply_opcode;
	u32 last_reply_payload;
	u8 expected_mesa_cmd;
	u32 last_mesa_status;
	struct work_struct fw_work;
};

/* Forward declaration of ASC Mailbox V4 send wrapper with doorbell commit */
static int touchid_mbox_send(struct apple_touchid2_device *drv, struct apple_mbox_msg msg);

/* Mailbox RX callback for handling SEP async events */
static void touchid_mbox_rx_callback(struct apple_mbox *mbox, struct apple_mbox_msg msg, void *cookie)
{
	struct apple_touchid2_device *drv = cookie;
	struct apple_mbox_msg reply;
	unsigned long flags;

	/* In ASC Mailbox V4, Endpoint ID is packed in msg0[7:0] */
	u8 ep = (u8)(msg.msg0 & 0xFF);
	u8 tag = (u8)((msg.msg0 >> 8) & 0xFF);
	u8 opcode = (u8)((msg.msg0 >> 16) & 0xFF);
	u8 param = (u8)((msg.msg0 >> 24) & 0xFF);
	u32 payload = (u32)(msg.msg0 >> 32);

	dev_info(drv->dev, "RX EP:0x%02x Op:0x%02x Tag:0x%02x Param:0x%02x Payload:0x%08x Msg0:0x%016llx Msg1:0x%08x\n", 
		 ep, opcode, tag, param, payload, msg.msg0, msg.msg1);

	spin_lock_irqsave(&drv->lock, flags);
	drv->last_reply_opcode = opcode;
	drv->last_reply_payload = payload;

	if (drv->expected_opcode && opcode == drv->expected_opcode) {
		complete(&drv->rom_ack);
		drv->expected_opcode = 0;
	}
	spin_unlock_irqrestore(&drv->lock, flags);

	/* ---------------------------------------------------------
	 * Endpoint 0x00: AppleSEPControl ('cntl')
	 * --------------------------------------------------------- */
	if (ep == EP_CONTROL) {
		/* Unsolicited OS Active Notification (0x0D, Tag 0x00) - No reply needed */
		if (opcode == OP_CONTROL_OS_ACTIVE) {
			dev_info(drv->dev, "sepOS OS_ACTIVE (0x0D) received on EP0! Secure Enclave runtime active.\n");
			drv->os_active = true;
			complete(&drv->os_active_barrier);
			return;
		}

		/* OS Active Sync Notification (0x11, Tag 0x00) -> Reply 0x12 ACK */
		if (opcode == OP_CONTROL_OS_ACTIVE_SYNC) {
			dev_info(drv->dev, "sepOS OS_ACTIVE_SYNC (0x11) received on EP0. Sending ACK 0x12.\n");
			reply.msg0 = 0x0000000000120000ULL; /* Opcode 0x12, Tag 0, Param 0, EP 0 */
			reply.msg1 = 0;
			touchid_mbox_send(drv, reply);
			drv->os_active = true;
			complete(&drv->os_active_barrier);
			return;
		}

		/* SEP Info Notification (0x29, Tag 0x00) */
		if (opcode == OP_CONTROL_SEP_INFO) {
			dev_info(drv->dev, "sepOS SEP_INFO (0x29) received on EP0: Payload=0x%08x\n", payload);
			return;
		}

		/* Synchronous Active Notification (0x15) */
		if (opcode == 0x15) {
			dev_info(drv->dev, "sepOS Synchronous Active (0x15) received on EP0!\n");
			drv->os_active = true;
			complete(&drv->os_active_barrier);
			return;
		}

		/* Boot ROM completion status (0x6A) */
		if (opcode == OP_REPLY_IMG4) {
			dev_info(drv->dev, "SEP Boot ROM accepted IMG4 firmware (0x6A) on EP0!\n");
			drv->img4_accepted = true;
			complete(&drv->rom_ack);
			return;
		}
	}

	/* ---------------------------------------------------------
	 * Endpoint 0xFE: Raw Booter & Shared Memory Endpoint
	 * --------------------------------------------------------- */
	if (ep == EP_BOOT_FAST) {
		dev_info(drv->dev, "EP 0xFE Event: Opcode:0x%02x Tag:0x%02x Status:0x%08x\n",
			 opcode, tag, payload);
		return;
	}

	/* ---------------------------------------------------------
	 * Endpoint 0xFD: AppleSEPDiscovery ('disc')
	 * --------------------------------------------------------- */
	if (ep == EP_DISCOVERY) {
		/* Opcode 0: Endpoint advertisement: Byte 3 = EP ID, Bytes 4..7 = FourCC Name */
		u8 disc_ep = (u8)((msg.msg0 >> 24) & 0xFF);
		u32 disc_name = (u32)(msg.msg0 >> 32);
		dev_info(drv->dev, "sepOS Discovery (EP 0xFD): Advertised EP 0x%02x ('%4.4s')\n",
			 disc_ep, (char *)&disc_name);
		if (disc_ep == EP_MESA) {
			dev_info(drv->dev, "sepOS announced Mesa Touch ID endpoint (0x04)!\n");
			drv->mesa_ready = true;
		}
		return;
	}

	/* ---------------------------------------------------------
	 * Endpoint 0xFF: IOP / Boot / RTKit Core Endpoint
	 * --------------------------------------------------------- */
	if (ep == EP_BOOT_ALT) {
		dev_info(drv->dev, "EP 0xFF Event: Opcode:0x%02x Tag:0x%02x Payload:0x%08x\n",
			 opcode, tag, payload);
		if (opcode == 0x74) {
			dev_info(drv->dev, ">>> SUCCESS: sepOS TRNG Ping ACK (0x74)! Entropy=0x%08x <<<\n", payload);
		}
		if (opcode == 0x65) {
			dev_info(drv->dev, ">>> SUCCESS: sepOS Endpoint 0x%02x Started (ACK 0x65)! <<<\n", tag);
		}
		return;
	}

	/* ---------------------------------------------------------
	 * Endpoint 0x04: Mesa Touch ID ('sbio')
	 * --------------------------------------------------------- */
	if (ep == EP_MESA) {
		dev_info(drv->dev, "Mesa Touch ID RX: Opcode:0x%02x Tag:0x%02x Status/Payload:0x%08x\n",
			 opcode, tag, payload);
		drv->last_mesa_status = payload;

		spin_lock_irqsave(&drv->lock, flags);
		if (!drv->expected_mesa_cmd || opcode == drv->expected_mesa_cmd) {
			drv->expected_mesa_cmd = 0;
			complete(&drv->mesa_ack);
		}
		spin_unlock_irqrestore(&drv->lock, flags);
		return;
	}

	/* ---------------------------------------------------------
	 * Endpoint 0xFF: Alternate Boot ROM Endpoint
	 * --------------------------------------------------------- */
	if (ep == EP_BOOT_ALT) {
		if (opcode == OP_REPLY_IMG4) {
			dev_info(drv->dev, "SEP Boot ROM accepted IMG4 firmware (0x6A) on EP 0xFF!\n");
			drv->img4_accepted = true;
			complete(&drv->rom_ack);
		}
		return;
	}
}

static void flush_dcache_poc(void *start, size_t size)
{
	unsigned long p = (unsigned long)start;
	unsigned long end = p + size;
	
	/* Clean data cache by VA to Point of Coherence (PoC) using ARM64 dc cvac */
	while (p < end) {
		asm volatile("dc cvac, %0" : : "r" (p) : "memory");
		p += 64; /* Standard 64-byte ARM64 cache line */
	}
	asm volatile("dsb sy; isb" : : : "memory");
}

/* Helper to load firmware into contiguous physical memory for SEPROM Phase 1 */
static int load_physical_fw(struct device *dev, const char *name, void **vaddr, phys_addr_t *paddr, size_t *allocated_size)
{
	const struct firmware *fw;
	struct page *pages;
	unsigned int order;
	int ret = request_firmware(&fw, name, dev);
	if (ret)
		return ret;

	order = get_order(fw->size);
	pages = alloc_pages(GFP_KERNEL | __GFP_ZERO, order);
	if (pages) {
		*vaddr = page_address(pages);
		*paddr = virt_to_phys(*vaddr);
	} else {
		/* Fallback to DMA/CMA allocator when runtime memory is fragmented */
		dma_addr_t dma_handle;
		*vaddr = dma_alloc_coherent(dev, fw->size, &dma_handle, GFP_KERNEL);
		if (!*vaddr) {
			release_firmware(fw);
			return -ENOMEM;
		}
		*paddr = (phys_addr_t)dma_handle;
	}
	*allocated_size = fw->size;

	/* Validate strict 4KB alignment required by AppleSEPBooter (line 11894) */
	if (*paddr & 0xFFF) {
		dev_err(dev, "Physical allocation 0x%llx is not 4KB aligned!\n", (u64)*paddr);
		release_firmware(fw);
		return -EFAULT;
	}

	memcpy(*vaddr, fw->data, fw->size);
	flush_dcache_poc(*vaddr, fw->size);

	dev_info(dev, "Loaded %s (Size: %zu, PhysAddr: 0x%llx, PFN: 0x%llx)\n",
		 name, fw->size, (u64)*paddr, (u64)(*paddr >> 12));
	release_firmware(fw);
	return 0;
}

static void free_physical_fw(void **vaddr, size_t size)
{
	if (*vaddr) {
		free_pages((unsigned long)*vaddr, get_order(size));
		*vaddr = NULL;
	}
}

static void flush_mbox_rx(struct apple_touchid2_device *drv)
{
	int drained;
	u32 idle = readl(drv->mbox->regs + 0x0000);
	u32 tx_110 = readl(drv->mbox->regs + 0x110);
	u32 rx_114 = readl(drv->mbox->regs + 0x114);
	u32 dbg[8];
	int i;

	for (i = 0; i < 8; i++)
		dbg[i] = readl(drv->mbox->regs + 0x150 + (i * 4));

	dev_info(drv->dev, "Mailbox Hardware Status: IDLE_STATUS(0x000)=0x%08x [TX_110]=0x%08x [RX_114]=0x%08x\n",
		 idle, tx_110, rx_114);
	dev_info(drv->dev, "=== Dumping Full Mailbox Debug Ring Buffer (0x200 bytes) ===\n");
	for (i = 0; i < 32; i++) {
		u32 w0 = readl(drv->mbox->regs + 0x150 + (i * 16) + 0);
		u32 w1 = readl(drv->mbox->regs + 0x150 + (i * 16) + 4);
		u32 w2 = readl(drv->mbox->regs + 0x150 + (i * 16) + 8);
		u32 w3 = readl(drv->mbox->regs + 0x150 + (i * 16) + 12);
		if (w0 || w1 || w2 || w3)
			dev_info(drv->dev, "  Entry [%02d]: %08x %08x %08x %08x\n", i, w0, w1, w2, w3);
	}

	dev_info(drv->dev, "Draining any pending messages from Mailbox RX FIFO...\n");
	drained = apple_mbox_poll(drv->mbox);
	dev_info(drv->dev, "Drained %d pending messages. FIFO Status: [TX_110]=0x%08x [RX_114]=0x%08x\n",
		 drained, readl(drv->mbox->regs + 0x110), readl(drv->mbox->regs + 0x114));
}

static int touchid_mbox_send(struct apple_touchid2_device *drv, struct apple_mbox_msg msg)
{
	int ret;

	ret = apple_mbox_send(drv->mbox, msg, false);
	if (!ret) {
		/* 
		 * Hardware Doorbell / Commit: In Apple ASC Mailbox V4, reading register +0x81c
		 * commits the TX message to the coprocessor and triggers hardware FIFO dispatch!
		 */
		readl(drv->mbox->regs + 0x81c);
	}
	return ret;
}

static int send_and_wait(struct apple_touchid2_device *drv, struct apple_mbox_msg msg, u8 expected, u32 *reply_payload, unsigned int timeout_ms)
{
	int ret;
	unsigned long flags;
	long t;

	spin_lock_irqsave(&drv->lock, flags);
	reinit_completion(&drv->rom_ack);
	drv->expected_opcode = expected;
	drv->last_reply_opcode = 0;
	drv->last_reply_payload = 0;
	spin_unlock_irqrestore(&drv->lock, flags);

	ret = touchid_mbox_send(drv, msg);
	if (ret) {
		dev_err(drv->dev, "Failed to send mailbox message (Opcode 0x%02x): %d\n",
			(u8)((msg.msg0 >> 16) & 0xFF), ret);
		spin_lock_irqsave(&drv->lock, flags);
		drv->expected_opcode = 0;
		spin_unlock_irqrestore(&drv->lock, flags);
		return ret;
	}

	dev_info(drv->dev, "TX -> Op:0x%02x Msg0:0x%016llx Msg1:0x%08x | FIFOs: [TX_110]=0x%08x [RX_114]=0x%08x\n",
		 (u8)((msg.msg0 >> 16) & 0xFF), msg.msg0, msg.msg1,
		 readl(drv->mbox->regs + 0x110), readl(drv->mbox->regs + 0x114));

	t = wait_for_completion_timeout(&drv->rom_ack, msecs_to_jiffies(timeout_ms));
	if (t == 0) {
		/* Timeout: poll once in case IRQ was missed or masked */
		apple_mbox_poll(drv->mbox);
		if (try_wait_for_completion(&drv->rom_ack))
			goto success;

		spin_lock_irqsave(&drv->lock, flags);
		drv->expected_opcode = 0;
		spin_unlock_irqrestore(&drv->lock, flags);

		dev_err(drv->dev, "Timeout waiting for SEP opcode 0x%02x (last rx op: 0x%02x). FIFOs at timeout: [TX_110]=0x%08x [RX_114]=0x%08x\n",
			expected, drv->last_reply_opcode,
			readl(drv->mbox->regs + 0x110), readl(drv->mbox->regs + 0x114));
		return -ETIMEDOUT;
	}

success:
	if (reply_payload) {
		spin_lock_irqsave(&drv->lock, flags);
		*reply_payload = drv->last_reply_payload;
		spin_unlock_irqrestore(&drv->lock, flags);
	}
	return 0;
}

/* Transmit command on Endpoint 0x04 (Mesa Touch ID 'sbio') and await reply */
static int __maybe_unused send_mesa_cmd(struct apple_touchid2_device *drv, u8 opcode, u8 param, u32 payload, unsigned int timeout_ms)
{
	struct apple_mbox_msg msg;
	unsigned long flags;
	int ret;
	long t;

	spin_lock_irqsave(&drv->lock, flags);
	reinit_completion(&drv->mesa_ack);
	drv->expected_mesa_cmd = opcode;
	drv->last_mesa_status = 0;
	spin_unlock_irqrestore(&drv->lock, flags);

	/* Endpoint 0x04, tag 0x01 */
	msg.msg0 = FORMAT_A_MSG(payload, param, opcode, 0x01, EP_MESA);
	msg.msg1 = 0;

	ret = touchid_mbox_send(drv, msg);
	if (ret) {
		dev_err(drv->dev, "Failed to send Mesa command 0x%02x to EP 0x04: %d\n", opcode, ret);
		return ret;
	}

	dev_info(drv->dev, "TX Mesa (EP 0x04) -> Op:0x%02x Param:0x%02x Payload:0x%08x | FIFOs: [TX_110]=0x%08x [RX_114]=0x%08x\n",
		 opcode, param, payload, readl(drv->mbox->regs + 0x110), readl(drv->mbox->regs + 0x114));

	t = wait_for_completion_timeout(&drv->mesa_ack, msecs_to_jiffies(timeout_ms));
	if (t == 0) {
		/* Poll once in case interrupt wasn't fired */
		apple_mbox_poll(drv->mbox);
		if (try_wait_for_completion(&drv->mesa_ack))
			return 0;

		spin_lock_irqsave(&drv->lock, flags);
		drv->expected_mesa_cmd = 0;
		spin_unlock_irqrestore(&drv->lock, flags);

		dev_warn(drv->dev, "Timeout waiting for Mesa EP 0x04 reply (Opcode: 0x%02x). Status: [TX_110]=0x%08x [RX_114]=0x%08x\n",
			 opcode, readl(drv->mbox->regs + 0x110), readl(drv->mbox->regs + 0x114));
		return -ETIMEDOUT;
	}

	return 0;
}

/* Implements the ground-truth AppleSEPBooter::bootSEP sequence verified from XNU kernelcache */
static int touchid_boot_rom_sequence(struct apple_touchid2_device *drv)
{
	struct apple_mbox_msg msg;
	u32 payload = 0;
	int ret;
	
	dev_info(drv->dev, "Kicking off Verified Ground-Truth SEP Boot ROM Sequence (EP 0xFF)...\n");

	flush_mbox_rx(drv);

	/* 
	 * Step 0: Test m1n1-verified TRNG Ping (Opcode 0x10) with Tag 0x00, EP 0xFF.
	 * Exactly matches m1n1/src/sep.c sep_get_random()!
	 */
	msg.msg0 = FORMAT_MSG(0, 0, OP_BOOT_GETRAND, 0x00, EP_BOOT);
	msg.msg1 = 0;
	dev_info(drv->dev, "Step 0: Sending m1n1 GETRAND ping (Opcode 0x10, Msg0: 0x%016llx)...\n", msg.msg0);
	ret = send_and_wait(drv, msg, OP_REPLY_GETRAND, &payload, 2000);
	if (ret == 0) {
		dev_info(drv->dev, "Step 0 OK: SEP Boot ROM ALIVE! (Reply 0x74, Random Payload: 0x%08x)\n", payload);
	} else {
		dev_warn(drv->dev, "Step 0: GETRAND ping timed out (ret=%d), testing Opcode 0x02 directly...\n", ret);
	}

	/* 
	 * Step 1: Opcode 0x02 (Status Check 1) -> wait for Reply 0x66 (Payload MUST == 1)
	 * Verified from AppleSEPBooter::bootSEP (0xfffffe0009cc7bb4, cmp w8, #1).
	 * Trying Tag 0x00 first (matching m1n1 wire convention), then Tag 0x01.
	 */
	msg.msg0 = FORMAT_MSG(0, 0, OP_BOOT_STATUS, 0x00, EP_BOOT);
	msg.msg1 = 0;
	dev_info(drv->dev, "Step 1: Querying Status Check 1 (Opcode 0x02, Tag 0x00, Msg0: 0x%016llx)...\n", msg.msg0);
	ret = send_and_wait(drv, msg, OP_REPLY_STATUS, &payload, 3000);
	if (ret) {
		msg.msg0 = FORMAT_MSG(0, 0, OP_BOOT_STATUS, 0x01, EP_BOOT);
		dev_info(drv->dev, "Step 1 retry: Querying Status Check 1 (Opcode 0x02, Tag 0x01, Msg0: 0x%016llx)...\n", msg.msg0);
		ret = send_and_wait(drv, msg, OP_REPLY_STATUS, &payload, 3000);
	}
	if (ret) {
		dev_err(drv->dev, "Status Check 1 failed or timed out: %d\n", ret);
		return ret;
	}
	if (payload != 1) {
		dev_err(drv->dev, "Status Check 1 failed: status = %u (expected 1)\n", payload);
		return -EPROTO;
	}
	dev_info(drv->dev, "Step 1 OK: Status Check 1 = 1 (Ready for TZ0 Carveout)\n");

	/* 
	 * Step 2: Opcode 0x05 (Boot TZ0 Carveout) -> wait for Reply 0x69
	 * Verified from AppleSEPBooter::bootSEP (0xfffffe0009cc7c28, param = 0 for production sepOS).
	 */
	msg.msg0 = FORMAT_A_MSG(0, 0, OP_BOOT_TZ0, 0x01, EP_BOOT);
	msg.msg1 = 0;
	dev_info(drv->dev, "Step 2: Sending Boot TZ0 (Opcode 0x05, Param 0)...\n");
	ret = send_and_wait(drv, msg, OP_REPLY_TZ0, NULL, 5000);
	if (ret) return ret;
	dev_info(drv->dev, "Step 2 OK: Accepted Tz0 (Reply 0x69)\n");

	/* 
	 * Step 3: Opcode 0x02 (Status Check 2) -> wait for Reply 0x66 (Payload MUST == 2)
	 * Verified from AppleSEPBooter::bootSEP (0xfffffe0009cc7c70, cmp w8, #2).
	 */
	msg.msg0 = FORMAT_A_MSG(0, 0, OP_BOOT_STATUS, 0x01, EP_BOOT);
	msg.msg1 = 0;
	dev_info(drv->dev, "Step 3: Querying Status Check 2 (Opcode 0x02)...\n");
	ret = send_and_wait(drv, msg, OP_REPLY_STATUS, &payload, 5000);
	if (ret) return ret;
	if (payload != 2) {
		dev_err(drv->dev, "Status Check 2 failed: status = %u (expected 2)\n", payload);
		return -EPROTO;
	}
	dev_info(drv->dev, "Step 3 OK: Status Check 2 = 2 (TZ0 Ready)\n");

	/* 
	 * Step 4: Opcode 0x06 (Boot IMG4 sepOS container) -> wait for Reply 0x6A
	 * Verified from AppleSEPBooter::bootSEP (0xfffffe0009cc7cd4, mov w8, #0x601).
	 */
	ret = load_physical_fw(drv->dev, "asahi/sep/sepOS.img4", 
			       &drv->sepos_vaddr, &drv->sepos_phys, &drv->sepos_size);
	if (ret) {
		dev_err(drv->dev, "Failed to load sepOS.img4: %d\n", ret);
		return ret;
	}

	msg.msg0 = FORMAT_A_MSG(drv->sepos_phys >> 12, 0x20, OP_BOOT_IMG4, 0x01, EP_BOOT);
	msg.msg1 = 0;
	dev_info(drv->dev, "Step 4: Sending Boot IMG4 (Opcode 0x06, Phys PFN: 0x%llx)...\n", 
		 (u64)(drv->sepos_phys >> 12));
	ret = send_and_wait(drv, msg, OP_REPLY_IMG4, NULL, 10000);
	if (ret) return ret;
	dev_info(drv->dev, "Step 4 OK: Accepted IMG4 (Reply 0x6A, SEPOS Booting!)\n");

	return 0;
}

static void touchid_init_shared_memory(struct apple_touchid2_device *drv)
{
	struct apple_sep_channel_entry *entries;

	if (!drv->dma_vaddr || drv->dma_size < SZ_64K)
		return;

	/* 1. Zero out entire shared memory buffer */
	memset(drv->dma_vaddr, 0, drv->dma_size);

	/* 2. Format master channel table at offset 0 */
	entries = (struct apple_sep_channel_entry *)drv->dma_vaddr;

	/* Entry 0: Low-Power Output Log ('ALPO', FourCC 'lpol') at +0x4000 */
	entries[0].tag = SEP_TAG_ALPO;
	entries[0].size = SZ_16K;
	entries[0].offset = SZ_16K;

	/* Entry 1: iBoot Log ('SIPI', FourCC 'ibot') at +0x8000 */
	entries[1].tag = SEP_TAG_SIPI;
	entries[1].size = SZ_16K;
	entries[1].offset = SZ_32K;

	/* Entry 2: Master SCOT Table Header ('SCOT') at offset 0 */
	entries[2].tag = SEP_TAG_SCOT;
	entries[2].size = 0x24;
	entries[2].offset = 0;

	/* Entry 3: Null sentinel terminator ('null') */
	entries[3].tag = SEP_TAG_NULL;
	entries[3].size = 0;
	entries[3].offset = 0;

	/* 3. Flush cache to Point of Coherence / DART */
	flush_dcache_poc(drv->dma_vaddr, drv->dma_size);
	dev_info(drv->dev, "Formatted DART Shared Memory Buffer (%zu KB) with 'ALPO', 'SIPI', 'SCOT' and 'null' terminator.\n",
		 drv->dma_size / 1024);
}

static int touchid_send_dma_registration(struct apple_touchid2_device *drv)
{
	struct apple_mbox_msg msg_in, msg_out;
	u8 page_count = 4; /* 16 KB channel sub-buffer = 4 pages (4096 bytes/page) */
	u32 dma_in_pfn = (u32)((drv->dma_handle + SZ_16K) >> 12);
	u32 dma_out_pfn = (u32)((drv->dma_handle + SZ_32K) >> 12);
	int ret;

	/*
	 * Ground-Truth verified in AppleSEPControl::_cmsgSET_DMA_CMD (0xfffffe0009cd986c):
	 * cmsgSET_DMA_IN points to Channel 0 ('ALPO') at offset +0x4000:
	 *   msg0[7:0]   = 0x00 (EP_CONTROL)
	 *   msg0[15:8]  = 0x01 (Tag 1)
	 *   msg0[23:16] = 0x19 (Opcode 0x19, cmsgSET_DMA_IN)
	 *   msg0[31:24] = page_count (4 pages = 16KB)
	 *   msg0[63:32] = dma_in_pfn
	 *   msg1        = 0x0
	 */
	msg_in.msg0 = (((u64)dma_in_pfn) << 32) |
		      (((u64)page_count) << 24) |
		      (0x19ULL << 16) |
		      (0x01ULL << 8) |
		      EP_CONTROL;
	msg_in.msg1 = 0;

	dev_info(drv->dev, "Transmitting cmsgSET_DMA_IN (Opcode 0x19) to EP 0x00: Pages=%u, PFN=0x%08x [Msg0:0x%016llx]\n",
		 page_count, dma_in_pfn, msg_in.msg0);

	ret = touchid_mbox_send(drv, msg_in);
	if (ret)
		return ret;

	/*
	 * cmsgSET_DMA_OUT points to Channel 1 ('SIPI') at offset +0x8000:
	 *   msg0[7:0]   = 0x00 (EP_CONTROL)
	 *   msg0[15:8]  = 0x02 (Tag 2)
	 *   msg0[23:16] = 0x1A (Opcode 0x1A, cmsgSET_DMA_OUT)
	 *   msg0[31:24] = page_count (4 pages = 16KB)
	 *   msg0[63:32] = dma_out_pfn
	 *   msg1        = 0x0
	 */
	msg_out.msg0 = (((u64)dma_out_pfn) << 32) |
		       (((u64)page_count) << 24) |
		       (0x1aULL << 16) |
		       (0x02ULL << 8) |
		       EP_CONTROL;
	msg_out.msg1 = 0;

	dev_info(drv->dev, "Transmitting cmsgSET_DMA_OUT (Opcode 0x1A) to EP 0x00: Pages=%u, PFN=0x%08x [Msg0:0x%016llx]\n",
		 page_count, dma_out_pfn, msg_out.msg0);

	return touchid_mbox_send(drv, msg_out);
}

static int touchid_send_booter_shmbuf(struct apple_touchid2_device *drv)
{
	struct apple_mbox_msg msg;
	u16 page_count = (u16)(drv->dma_size >> 12);
	u32 iova_pfn = (u32)(drv->dma_handle >> 12);

	/*
	 * Ground-truth verified in AppleSEPBooter::bootSEP (0xfffffe00099bbdb4 - 0xfffffe00099bbe44):
	 * When sepfw-booted is TRUE, AppleSEPBooter transmits:
	 *   msg0[7:0]   = 0xFE (EP_BOOT_FAST)
	 *   msg0[15:8]  = 0x01 (Tag 1)
	 *   msg0[31:16] = page_count (16 pages = 64KB)
	 *   msg0[63:32] = iova_pfn (dma_handle >> 12)
	 *   msg1        = 0x0
	 */
	msg.msg0 = (((u64)iova_pfn) << 32) |
		   (((u64)page_count) << 16) |
		   (0x01ULL << 8) |
		   EP_BOOT_FAST;
	msg.msg1 = 0;

	dev_info(drv->dev, "Transmitting Booter Shmbuf Registration to EP 0xFE: Pages=%u, PFN=0x%08x [Msg0:0x%016llx]\n",
		 page_count, iova_pfn, msg.msg0);

	return touchid_mbox_send(drv, msg);
}

static int touchid_send_timebase_sync(struct apple_touchid2_device *drv)
{
	struct apple_mbox_msg msg;
	u64 time_ticks;

	/*
	 * Ground-truth verified in AppleSEPBooter::_timebaseUpdate (0xfffffe00099bb388 - 0xfffffe00099bb3b8):
	 *   msg0[7:0]  = 0xFE (EP_BOOT_FAST)
	 *   msg0[63:8] = time_ticks (continuous time, cntpct_el0)
	 *   msg1       = 0x0
	 */
	asm volatile("mrs %0, cntpct_el0" : "=r"(time_ticks));

	msg.msg0 = (time_ticks & ~0xFFULL) | EP_BOOT_FAST;
	msg.msg1 = 0;

	dev_info(drv->dev, "Transmitting 24MHz Timebase Sync to EP 0xFE: Msg0=0x%016llx (Ticks=%llu)\n",
		 msg.msg0, time_ticks);

	return touchid_mbox_send(drv, msg);
}

static void touchid_fw_work_handler(struct work_struct *work)
{
	struct apple_touchid2_device *drv = container_of(work, struct apple_touchid2_device, fw_work);
	u32 tx_110 = readl(drv->mbox->regs + 0x110);
	bool sepos_active = false;
	int ack_idx = -1;
	int ret;
	int i;

	/* 
	 * Scan all 8 reply slots in the Mailbox Debug Ring Buffer (entries 8 through 15).
	 * If iBoot already booted sepOS into DRAM (ACK 0x6A) or OS_ACTIVE_SYNC (ACK 0x75):
	 * Skip the dormant Boot ROM sequence entirely!
	 */
	for (i = 8; i < 16; i++) {
		u32 ack = readl(drv->mbox->regs + 0x150 + (i * 16));
		if ((ack & 0xFFFF00FF) == 0x006a00ff || (ack & 0xFFFF00FF) == 0x007500ff) {
			sepos_active = true;
			ack_idx = i;
			break;
		}
	}

	dev_info(drv->dev, "Checking SEP Hardware Boot State: TX_110=0x%08x, DRAM Active=%d (Slot %d)\n",
		 tx_110, sepos_active, ack_idx);

	if (sepos_active) {
		dev_info(drv->dev, "sepOS verified already running in DRAM (Slot %d)! Skipping Boot ROM phase.\n", ack_idx);
		goto runtime_active;
	}

	/* Otherwise, execute Boot ROM sequence */
	ret = touchid_boot_rom_sequence(drv);
	if (ret) {
		dev_warn(drv->dev, "Boot ROM sequence returned %d, falling back to runtime probe...\n", ret);
	}

runtime_active:
	dev_info(drv->dev, "--- Entering sepOS Runtime Protocol Phase ---\n");
	flush_mbox_rx(drv);

	/* 
	 * Ground-Truth macOS XNU startup sequence:
	 * 1. Format DART Shared Memory Buffer with 'SCOT' channel table & 'null' terminator
	 */
	touchid_init_shared_memory(drv);

	/* 
	 * 2. AppleSEPBooter fast-path: Register Shared Memory Buffer on Endpoint 0xFE!
	 */
	ret = touchid_send_booter_shmbuf(drv);
	if (ret)
		dev_err(drv->dev, "Failed to send booter shmbuf registration to EP 0xFE: %d\n", ret);

	/* 
	 * 3. AppleSEPBooter::_timebaseUpdate(): Send 24MHz continuous timebase on Endpoint 0xFE!
	 */
	ret = touchid_send_timebase_sync(drv);
	if (ret)
		dev_err(drv->dev, "Failed to send timebase sync to EP 0xFE: %d\n", ret);

	/* 
	 * 4. AppleSEPControl::_cmsgSET_DMA_CMD: Register Dual DMA on Endpoint 0x00!
	 */
	ret = touchid_send_dma_registration(drv);
	if (ret)
		dev_err(drv->dev, "Failed to send DMA registration to EP 0x00: %d\n", ret);

	/* 
	 * 4. Active Polling Loop: Poll apple_mbox_poll() directly to catch replies immediately
	 */
	{
		int poll_i;
		dev_info(drv->dev, "Entering active Mailbox poll loop (50 x 100ms)...\n");
		for (poll_i = 0; poll_i < 50; poll_i++) {
			readl(drv->mbox->regs + 0x81c); /* Ensure hardware TX dispatch */
			readl(drv->mbox->regs + 0x83c); /* Ensure hardware RX acknowledge */
			apple_mbox_poll(drv->mbox);
			if (drv->os_active) {
				dev_info(drv->dev, ">>> SUCCESS: sepOS runtime active signaled during poll cycle %d! <<<\n", poll_i);
				break;
			}
			msleep(100);
		}
	}

	if (drv->os_active) {
		dev_info(drv->dev, ">>> SUCCESS: sepOS runtime control handshake established (kSEPStateActive)! <<<\n");
	} else {
		dev_warn(drv->dev, "sepOS OS_ACTIVE not yet signaled; polling mailbox status...\n");
		flush_mbox_rx(drv);
	}

	dev_info(drv->dev, "Apple Touch ID driver Phase 1 runtime initialization complete.\n");
	return;
}

static ssize_t shmbuf_dump_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	struct apple_touchid2_device *drv = dev_get_drvdata(dev);
	int len = 0;
	int i;
	u32 *words;

	if (!drv || !drv->dma_vaddr)
		return -EINVAL;

	words = (u32 *)drv->dma_vaddr;
	len += scnprintf(buf + len, PAGE_SIZE - len, "=== DART Shared Memory Buffer (IOVA=0x%08x) ===\n", (u32)drv->dma_handle);
	len += scnprintf(buf + len, PAGE_SIZE - len, "--- SCOT Table ---\n");
	for (i = 0; i < 16; i += 4) {
		len += scnprintf(buf + len, PAGE_SIZE - len, "  [%04x]: %08x %08x %08x %08x\n",
				 i * 4, words[i], words[i+1], words[i+2], words[i+3]);
	}
	len += scnprintf(buf + len, PAGE_SIZE - len, "--- ALPO Region (+0x4000) ---\n");
	for (i = 0x4000/4; i < 0x4000/4 + 16; i += 4) {
		len += scnprintf(buf + len, PAGE_SIZE - len, "  [%04x]: %08x %08x %08x %08x\n",
				 i * 4, words[i], words[i+1], words[i+2], words[i+3]);
	}
	len += scnprintf(buf + len, PAGE_SIZE - len, "--- SIPI Region (+0x8000) ---\n");
	for (i = 0x8000/4; i < 0x8000/4 + 16; i += 4) {
		len += scnprintf(buf + len, PAGE_SIZE - len, "  [%04x]: %08x %08x %08x %08x\n",
				 i * 4, words[i], words[i+1], words[i+2], words[i+3]);
	}
	return len;
}
static DEVICE_ATTR_RO(shmbuf_dump);

static ssize_t send_cmd_store(struct device *dev, struct device_attribute *attr, const char *buf, size_t count)
{
	struct apple_touchid2_device *drv = dev_get_drvdata(dev);
	u64 msg0 = 0;
	u32 msg1 = 0;
	struct apple_mbox_msg msg;

	if (sscanf(buf, "%llx %x", &msg0, &msg1) < 1)
		return -EINVAL;

	msg.msg0 = msg0;
	msg.msg1 = msg1;
	dev_info(drv->dev, "sysfs trigger: Sending msg0=0x%016llx msg1=0x%08x\n", msg0, msg1);
	touchid_mbox_send(drv, msg);
	return count;
}
static DEVICE_ATTR_WO(send_cmd);

static int apple_touchid2_probe(struct platform_device *pdev)
{
	struct apple_touchid2_device *drv;
	int ret;

	/* Allocate device context */
	drv = devm_kzalloc(&pdev->dev, sizeof(*drv), GFP_KERNEL);
	if (!drv)
		return -ENOMEM;

	drv->dev = &pdev->dev;
	platform_set_drvdata(pdev, drv);
	spin_lock_init(&drv->lock);
	init_completion(&drv->rom_ack);
	init_completion(&drv->os_active_barrier);
	init_completion(&drv->mesa_ack);

	/* 
	 * Bind to the real Device Tree node /soc/sep@396400000 
	 * to attach to PMGR power-domain 0x4e and DART IOMMU 0x4d!
	 */
	if (!pdev->dev.of_node) {
		pdev->dev.of_node = of_find_node_by_path("/soc/sep@396400000");
	}

	dev_pm_domain_attach(&pdev->dev, true);

	pm_runtime_enable(&pdev->dev);
	ret = pm_runtime_resume_and_get(&pdev->dev);
	if (ret < 0) {
		dev_err(&pdev->dev, "Failed to power on SEP hardware domain!\n");
		pm_runtime_disable(&pdev->dev);
		return ret;
	}
	dev_info(&pdev->dev, "SEP PMGR power domain powered on and active!\n");

	/* 
	 * 1. Request Mailbox Channel from the instantiated mbox@396408000 device
	 */
	{
		struct device_node *mbox_np = of_find_node_by_path("/soc/mbox@396408000");
		struct platform_device *mbox_pdev = NULL;
		if (mbox_np) {
			mbox_pdev = of_find_device_by_node(mbox_np);
			of_node_put(mbox_np);
		}
		if (mbox_pdev) {
			drv->mbox = platform_get_drvdata(mbox_pdev);
			device_link_add(&pdev->dev, &mbox_pdev->dev, DL_FLAG_PM_RUNTIME);
		}
		if (!drv->mbox) {
			dev_err(&pdev->dev, "Failed to get apple_mbox from 396408000.mbox\n");
			return -ENODEV;
		}
	}
	
	drv->mbox->rx = touchid_mbox_rx_callback;
	drv->mbox->cookie = drv;
	
	ret = apple_mbox_start(drv->mbox);
	if (ret) {
		dev_err(&pdev->dev, "Failed to start mailbox channel\n");
		return ret;
	}

	/* 
	 * 2. Allocate DART DMA Coherent Memory for Phase 2 
	 * Provides IOVA for the Out-of-Line 0xFC tagged mailbox packets.
	 */
	drv->dma_size = SZ_64K; 
	drv->dma_vaddr = dma_alloc_coherent(&pdev->dev, drv->dma_size, 
					    &drv->dma_handle, GFP_KERNEL);
	if (!drv->dma_vaddr) {
		dev_err(&pdev->dev, "Failed to allocate DART DMA coherent memory\n");
		ret = -ENOMEM;
		goto err_stop_mbox;
	}

	dev_info(&pdev->dev, "Allocated DART DMA Buffer: VAddr=%p, IOVA=%pad\n",
		 drv->dma_vaddr, &drv->dma_handle);

	/* Create sysfs debug entries */
	ret = device_create_file(&pdev->dev, &dev_attr_shmbuf_dump);
	if (ret)
		dev_warn(&pdev->dev, "Failed to create shmbuf_dump sysfs file\n");
	ret = device_create_file(&pdev->dev, &dev_attr_send_cmd);
	if (ret)
		dev_warn(&pdev->dev, "Failed to create send_cmd sysfs file\n");

	/* Schedule firmware loading asynchronously to unblock probe */
	INIT_WORK(&drv->fw_work, touchid_fw_work_handler);
	schedule_work(&drv->fw_work);

	dev_info(&pdev->dev, "Apple Touch ID driver probe completed (Firmware loading in background)\n");
	return 0;

err_stop_mbox:
	if (drv->mbox)
		apple_mbox_stop(drv->mbox);
	pm_runtime_disable(&pdev->dev);
	return ret;
}

static void apple_touchid2_remove(struct platform_device *pdev)
{
	struct apple_touchid2_device *drv = platform_get_drvdata(pdev);

	device_remove_file(&pdev->dev, &dev_attr_shmbuf_dump);
	device_remove_file(&pdev->dev, &dev_attr_send_cmd);

	cancel_work_sync(&drv->fw_work);

	free_physical_fw(&drv->sepos_vaddr, drv->sepos_size);

	if (drv->dma_vaddr)
		dma_free_coherent(&pdev->dev, drv->dma_size, 
				  drv->dma_vaddr, drv->dma_handle);

	if (drv->mbox) {
		apple_mbox_stop(drv->mbox);
	}

	pm_runtime_put_sync(&pdev->dev);
	pm_runtime_disable(&pdev->dev);

	dev_info(&pdev->dev, "Apple Touch ID driver cleanly removed\n");
}

/* Device Tree Matching (to be matched via DT node in Asahi Linux) */
static const struct of_device_id apple_touchid2_of_match[] = {
	{ .compatible = "apple,sep" },
	{ }
};
MODULE_DEVICE_TABLE(of, apple_touchid2_of_match);

static struct platform_driver apple_touchid2_driver = {
	.probe = apple_touchid2_probe,
	.remove = apple_touchid2_remove,
	.driver = {
		.name = DRIVER_NAME,
		.of_match_table = apple_touchid2_of_match,
	},
};

static int __init apple_touchid2_init(void)
{
	return platform_driver_register(&apple_touchid2_driver);
}

static void __exit apple_touchid2_exit(void)
{
	platform_driver_unregister(&apple_touchid2_driver);
}

module_init(apple_touchid2_init);
module_exit(apple_touchid2_exit);
MODULE_AUTHOR("Antigravity <ai@google.com>");
MODULE_DESCRIPTION("Apple Silicon Touch ID / SEP Driver (Asahi Linux)");
MODULE_LICENSE("GPL v2");
MODULE_FIRMWARE("asahi/sep/sepOS.img4");
