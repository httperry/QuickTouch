// SPDX-License-Identifier: GPL-2.0-only
/*
 * Apple Silicon Secure Enclave Processor (SEP) Core Bus Driver
 *
 * Copyright (C) 2026 Antigravity Authors
 */

#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt

#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/init.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/of_platform.h>
#include <linux/pm_runtime.h>
#include <linux/pm_domain.h>
#include <linux/dma-mapping.h>
#include <linux/io.h>
#include <linux/delay.h>
#include <linux/slab.h>
#include <linux/workqueue.h>
#include <linux/list.h>
#include <linux/mutex.h>
#include <linux/iommu.h>
#include <linux/soc/apple/mailbox.h>

#include "apple_sep.h"
#include "asahi_manifests.h"

#define APPLE_SEP_VERSION "0.4.0"
#define APPLE_SEP_IOVA_BASE 0x005b4000ULL

/* Modern Apple Silicon sepOS Shared Memory Channel FourCC Constants */
#define SEP_TAG_CINP 0x504E4943 /* 'CINP' Fast IPC Input Ring / Panic Buffer (32KB) */
#define SEP_TAG_FLAG 0x464C4147 /* 'FLAG' Boot flags / xART indicator (16KB) */
#define SEP_TAG_ALPO 0x414C504F /* 'ALPO' LocalPolicy manifest / in-channel (16KB) */
#define SEP_TAG_SIPI 0x53495049 /* 'IPIS' iBoot manifest / out-channel (16KB) */
#define SEP_TAG_IPIS SEP_TAG_SIPI
#define SEP_TAG_SCOT 0x53434F54 /* 'SCOT' Test scratchpad (16KB) */
#define SEP_TAG_NSCO 0x434F4E53 /* 'NSCO' Console Log (16KB) */
#define SEP_TAG_CONS SEP_TAG_NSCO
#define SEP_TAG_DBUG 0x44425547 /* 'DBUG' Debug Log (16KB) */
#define SEP_TAG_CORE 0x434F5245 /* 'CORE' Core Dump (16KB) */
#define SEP_TAG_TRAC 0x54524143 /* 'TRAC' Trace Log (256KB) */
#define SEP_TAG_SDIT 0x54494453 /* 'SDIT' TIDS (16KB) */
#define SEP_TAG_GRAD 0x44415247 /* 'GRAD' DARG (16KB) */
#define SEP_TAG_GOLM 0x4D4C4F47 /* 'GOLM' MLOG (16KB) */
#define SEP_TAG_NULL 0x6E756C6C /* 'null' Sentinel Terminator (matching XNU @ 0xfffffe00074ad4a0) */

static int debug = 1; /* Default to verbose (1) during active development */
module_param(debug, int, 0644);
MODULE_PARM_DESC(debug, "Verbosity level: 0=clean production, 1=verbose protocol tracing, 2=full dumps");

static int dma_mask_bits = 24; /* 24-bit DMA mask = 16MB aperture (< 0x01000000), matching macOS slave addr 0x5b4000 */
module_param(dma_mask_bits, int, 0644);
MODULE_PARM_DESC(dma_mask_bits, "DMA address mask bits (default 24 = 16MB aperture, 30 = 1GB aperture)");

static int shm_preset = 1; /* 1=Clean macOS 3-ch (20 pages, 0x14000, default), 0=macOS 5-ch (28 pages), 2=Debug 10-ch */
module_param(shm_preset, int, 0644);
MODULE_PARM_DESC(shm_preset, "Shared memory layout preset: 1=Clean macOS 3-ch (20 pages, 0x14000, default), 0=macOS 5-ch (28 pages, 0x1c000), 2=Debug 10-ch (108 pages, 0x6c000)");

static int shm_round_sizes = 1;
module_param(shm_round_sizes, int, 0644);
MODULE_PARM_DESC(shm_round_sizes, "Round channel entry declared sizes to 16KB in table (1=yes matching XNU, 0=raw)");

static bool send_wake = false;
module_param(send_wake, bool, 0644);
MODULE_PARM_DESC(send_wake, "Send cmsgWAKE on EP 0x00 (default false, matching macOS pure passive wait)");

static bool use_phys = false;
module_param(use_phys, bool, 0644);
MODULE_PARM_DESC(use_phys, "Pass physical address PFN instead of IOVA PFN to sepOS on EP 0xFE");

static bool send_tb = false;
module_param(send_tb, bool, 0644);
MODULE_PARM_DESC(send_tb, "Send 24MHz Timebase Sync on EP 0xFE (default false, matching AppleSEPBooter booter shmbuf dispatch)");

#define sep_dbg(sdev, fmt, ...) \
	do { \
		if (unlikely(debug >= 1)) \
			dev_info((sdev)->dev, "[DEBUG] " fmt, ##__VA_ARGS__); \
	} while (0)

enum sep_boot_stage {
	SEP_BOOT_UNKNOWN = 0,
	SEP_BOOT_COLD_NOT_BOOTED,
	SEP_BOOT_WARM_IBOOT,
	SEP_BOOT_FAILED,
};

enum sep_shm_state {
	SEP_SHM_NONE = 0,
	SEP_SHM_ALLOCATED,
	SEP_SHM_FORMATTED,
	SEP_SHM_REGISTERED,
	SEP_SHM_FAILED,
};

enum sep_tb_state {
	SEP_TB_NONE = 0,
	SEP_TB_SYNCED,
	SEP_TB_FAILED,
};

enum sep_os_state {
	SEP_OS_INITIALIZING = 0,
	SEP_OS_POLLING_HANDSHAKE,
	SEP_OS_ACTIVE,
	SEP_OS_TIMEOUT,
	SEP_OS_ERROR,
};

struct apple_sep_channel_entry {
	u32 tag;
	u32 size;
	u64 offset;
} __attribute__((packed));

struct apple_sep_device {
	struct device *dev;
	struct apple_mbox *mbox;
	void __iomem *wrapper_base; /* ASC MMIO wrapper base @ 0x396400000 for core wake strobe */
	
	/* DART Shared Memory Buffer */
	void *dma_vaddr;
	struct page *dma_pages;
	phys_addr_t dma_phys;
	unsigned int alloc_order;
	dma_addr_t dma_handle;
	u64 slave_addr;
	bool mapped_at_slave_addr;
	size_t dma_size;
	size_t shm_total_size;

	/* Hardware & Protocol Status */
	bool dram_booted;
	bool booter_reply_received;
	bool os_active;
	bool d2_received;		/* SEP sent Op=0xD2 requesting shmbuf location */
	bool shmbuf_sent;		/* We sent shmbuf on EP=0xFE at least once */
	enum sep_boot_stage boot_stage;
	enum sep_shm_state shm_state;
	enum sep_tb_state tb_state;
	enum sep_os_state os_state;
	int last_error;
	char status_str[256];

	struct work_struct init_work;
	struct mutex lock;
};

static struct apple_sep_device *g_sep_dev;
static DEFINE_MUTEX(sep_drivers_lock);
static LIST_HEAD(sep_endpoint_drivers);

static void flush_dcache_poc(void *start, size_t size)
{
	unsigned long p = (unsigned long)start;
	unsigned long end = p + size;

	while (p < end) {
		asm volatile("dc cvac, %0" : : "r" (p) : "memory");
		p += 64;
	}
	asm volatile("dsb sy; isb" : : : "memory");
}

static const char *sep_ep_name(u8 ep)
{
	switch (ep) {
	case APPLE_SEP_EP_CONTROL:   return "cntl";
	case APPLE_SEP_EP_MESA:      return "mesa";
	case APPLE_SEP_EP_DISCOVERY: return "disc";
	case APPLE_SEP_EP_BOOT_FAST: return "boot";
	case APPLE_SEP_EP_BOOT_ROM:  return "rom ";
	default:                     return "unk ";
	}
}

static const char *sep_op_name(u8 ep, u8 op)
{
	if (ep == APPLE_SEP_EP_CONTROL) {
		switch (op) {
		case 0x0D: return "cmsgOS_ACTIVE";
		case 0x0E: return "cmsgWAKE";
		case 0x0F: return "cmsgNAP_ACK";
		case 0x10: return "cmsgWRAP_NOTIFY";
		case 0x11: return "cmsgPING";
		case 0x12: return "cmsgPONG";
		case 0x15: return "cmsgWAKE_ACK";
		case 0x19: return "cmsgSET_DMA_IN";
		case 0x1A: return "cmsgSET_DMA_OUT";
		default:   return "cmsg_unk";
		}
	} else if (ep == APPLE_SEP_EP_BOOT_ROM) {
		switch (op) {
		case 0x02: return "PING";
		case 0x05: return "BOOT_TZ0";
		case 0x06: return "BOOT_IMG4";
		case 0x10: return "TRNG";
		default:   return "rom_unk";
		}
	} else if (ep == APPLE_SEP_EP_DISCOVERY) {
		switch (op) {
		case 0x00: return "ANNOUNCE_EP";
		case 0x01: return "DISC_DONE";
		default:   return "disc_unk";
		}
	}
	return "unk";
}

static void sep_decode_fifo(u32 reg, u8 *wptr, u8 *rptr, u32 *depth, bool *empty, bool *full)
{
	u8 w = (reg >> 8) & 0xF;
	u8 r = (reg >> 12) & 0xF;
	bool e = !!(reg & 0x20000);
	bool f = !!(reg & 0x10000);
	u32 d;

	if (e)
		d = 0;
	else if (f)
		d = 16;
	else
		d = (w - r) & 0xF;

	if (wptr) *wptr = w;
	if (rptr) *rptr = r;
	if (depth) *depth = d;
	if (empty) *empty = e;
	if (full) *full = f;
}

static void sep_get_fifo_status(struct apple_sep_device *sdev, u32 *tx_depth, u32 *rx_depth)
{
	u32 tx_reg, rx_reg;

	if (!sdev || !sdev->mbox || !sdev->mbox->regs) {
		if (tx_depth) *tx_depth = 0;
		if (rx_depth) *rx_depth = 0;
		return;
	}

	tx_reg = readl(sdev->mbox->regs + 0x110);
	rx_reg = readl(sdev->mbox->regs + 0x114);

	sep_decode_fifo(tx_reg, NULL, NULL, tx_depth, NULL, NULL);
	sep_decode_fifo(rx_reg, NULL, NULL, rx_depth, NULL, NULL);
}

static void sep_update_status(struct apple_sep_device *sdev, int err)
{
	u32 tx_depth = 0, rx_depth = 0;
	const char *boot_str;
	const char *shm_str;
	const char *tb_str;
	const char *os_str;
	char err_str[32];

	sdev->last_error = err;
	sep_get_fifo_status(sdev, &tx_depth, &rx_depth);

	switch (sdev->boot_stage) {
	case SEP_BOOT_WARM_IBOOT:       boot_str = "WARM_IBOOT"; break;
	case SEP_BOOT_COLD_NOT_BOOTED:  boot_str = "COLD_UNBOOTED"; break;
	case SEP_BOOT_FAILED:           boot_str = "FAILED"; break;
	default:                        boot_str = "INIT"; break;
	}

	switch (sdev->shm_state) {
	case SEP_SHM_REGISTERED:  shm_str = "SCOT_REG_0xFE"; break;
	case SEP_SHM_FORMATTED:   shm_str = "SCOT_FORMATTED"; break;
	case SEP_SHM_ALLOCATED:   shm_str = "DART_ALLOC_OK"; break;
	case SEP_SHM_FAILED:      shm_str = "DART_FAULT"; break;
	default:                  shm_str = "NONE"; break;
	}

	switch (sdev->tb_state) {
	case SEP_TB_SYNCED:  tb_str = "24MHZ_SYNCED"; break;
	case SEP_TB_FAILED:  tb_str = "TX_FAILED"; break;
	default:             tb_str = "DEFERRED"; break;
	}

	switch (sdev->os_state) {
	case SEP_OS_ACTIVE:             os_str = "ACTIVE_0x0D"; break;
	case SEP_OS_POLLING_HANDSHAKE:  os_str = "AWAITING_0x0D"; break;
	case SEP_OS_TIMEOUT:            os_str = "TIMEOUT_0x0D"; break;
	case SEP_OS_ERROR:              os_str = "ERROR"; break;
	default:                        os_str = "INIT"; break;
	}

	if (err == 0) {
		snprintf(err_str, sizeof(err_str), "0:NONE");
	} else if (err == -ETIMEDOUT) {
		snprintf(err_str, sizeof(err_str), "ETIMEDOUT:HANDSHAKE_WAIT");
	} else if (err == -ENODEV) {
		snprintf(err_str, sizeof(err_str), "ENODEV:NO_HARDWARE");
	} else if (err == -EBUSY) {
		snprintf(err_str, sizeof(err_str), "EBUSY:MBOX_TX_FULL");
	} else if (err == -ENOMEM) {
		snprintf(err_str, sizeof(err_str), "ENOMEM:DART_ALLOC");
	} else {
		snprintf(err_str, sizeof(err_str), "%d:EIO", err);
	}

	scnprintf(sdev->status_str, sizeof(sdev->status_str),
		  "SEP-STATUS: [VER:%s] [FW:%s] [SHM:%s] [TB:%s] [FIFO:TX_D=%u,RX_D=%u] [OS:%s] [ERR:%s]",
		  APPLE_SEP_VERSION, boot_str, shm_str, tb_str, tx_depth, rx_depth, os_str, err_str);

	dev_info(sdev->dev, "%s\n", sdev->status_str);
}

static int sep_mbox_send(struct apple_sep_device *sdev, struct apple_mbox_msg msg)
{
	unsigned long flags;
	int timeout_us = 100000; /* 100ms timeout for TX FIFO full */
	u32 status;
	u8 ep = msg.msg0 & 0xFF;
	u8 tag = (msg.msg0 >> 8) & 0xFF;
	u8 opcode = (msg.msg0 >> 16) & 0xFF;
	u8 param = (msg.msg0 >> 24) & 0xFF;
	u32 payload = (u32)(msg.msg0 >> 32);
	u32 tx_depth = 0, rx_depth = 0;

	if (!sdev || !sdev->mbox || !sdev->mbox->regs)
		return -ENODEV;

	/* Wait until TX FIFO is not full (bit 16 of status at regs + 0x110) */
	while ((status = readl(sdev->mbox->regs + 0x110)) & 0x10000) {
		if (timeout_us <= 0) {
			dev_err(sdev->dev, "[apple_sep:L2:MBOX] TX FIFO full timeout (status=0x%08x)\n", status);
			return -EBUSY;
		}
		udelay(10);
		timeout_us -= 10;
	}

	/*
	 * Atomic 128-bit store matching AppleASCWrapV4::_inboxEPv (stp x8, x9, [0x396408800]).
	 * Upstream Linux apple_mbox_send performs two separate 64-bit str instructions, which
	 * on ASC V4 latches msg0 prematurely and advances the FIFO write pointer before msg1 is set.
	 */
	spin_lock_irqsave(&sdev->mbox->tx_lock, flags);
	asm volatile(
		"dsb st\n\t"
		"stp %0, %1, [%2]\n\t"
		"dsb st\n\t"
		:
		: "r" (msg.msg0), "r" ((u64)msg.msg1), "r" (sdev->mbox->regs + 0x800)
		: "memory"
	);
	spin_unlock_irqrestore(&sdev->mbox->tx_lock, flags);

	sep_get_fifo_status(sdev, &tx_depth, &rx_depth);
	dev_info(sdev->dev,
		 "[apple_sep:L2:MBOX] TX: EP=0x%02x(%s) Tag=0x%02x Op=0x%02x(%s) Param=0x%02x Payload=0x%08x [Msg0=0x%016llx Msg1=0x%08x] (FIFO TX_D=%u RX_D=%u)\n",
		 ep, sep_ep_name(ep), tag, opcode, sep_op_name(ep, opcode), param, payload,
		 msg.msg0, msg.msg1, tx_depth, rx_depth);

	return 0;
}

int apple_sep_send_msg(struct apple_sep_device *sdev, struct apple_mbox_msg msg)
{
	if (!sdev || !sdev->mbox)
		return -ENODEV;
	return sep_mbox_send(sdev, msg);
}
EXPORT_SYMBOL_GPL(apple_sep_send_msg);

bool apple_sep_is_active(void)
{
	return g_sep_dev && g_sep_dev->os_active;
}
EXPORT_SYMBOL_GPL(apple_sep_is_active);

static void sep_format_shared_memory(struct apple_sep_device *sdev)
{
	struct apple_sep_channel_entry *entries;
	u32 *scot_hdr;

	if (!sdev->dma_vaddr || sdev->dma_size < sdev->shm_total_size)
		return;

	memset(sdev->dma_vaddr, 0, sdev->dma_size);
	entries = (struct apple_sep_channel_entry *)sdev->dma_vaddr;

	if (shm_preset == 0) {
		/*
		 * macOS Production 5-Channel Layout (28 pages = 0x1c000 = 112 KB)
		 * Verified from live macOS Sonoma boot log on this exact Apple M2 Pro:
		 *   AppleSEPBooter::bootSEP: Shmbuf for SEP: { slave addr = 0x5b4000, size = 0x1c000 }
		 * All channel declared sizes in the table are page-aligned to 16KB (0x4000)
		 * by AppleSEPSharedMemoryBuffer::createWithOwnerChannelsAndMapper.
		 */
		sdev->shm_total_size = 0x1c000;

		entries[0].tag = SEP_TAG_CINP;
		entries[0].size = 0x8000;
		entries[0].offset = 0x4000;

		entries[1].tag = SEP_TAG_FLAG;
		entries[1].size = shm_round_sizes ? 0x4000 : 0x1000;
		entries[1].offset = 0xc000;

		entries[2].tag = SEP_TAG_ALPO;
		entries[2].size = 0x4000;
		entries[2].offset = 0x10000;

		entries[3].tag = SEP_TAG_IPIS;
		entries[3].size = 0x4000;
		entries[3].offset = 0x14000;

		entries[4].tag = SEP_TAG_SCOT;
		entries[4].size = shm_round_sizes ? 0x4000 : 0x24;
		entries[4].offset = 0x18000;

		entries[5].tag = SEP_TAG_NULL;
		entries[5].size = 0;
		entries[5].offset = 0;

		/* CINP Channel (+0x4000): bootStage = 1 (AppleSEPPanicBuffer::_updateBufferEv @ 0xfffffe00099b13bc) */
		*(u8 *)(sdev->dma_vaddr + 0x4000) = 0x01;

		/* Initialize SCOT Header Payload at offset +0x18000 */
		scot_hdr = (u32 *)(sdev->dma_vaddr + 0x18000);
		*scot_hdr = 0x20; /* 32 bytes data length */
		memcpy(sdev->dma_vaddr + 0x18004, "This is my wonderful test data!\0", 32);

		/* Initialize FLAG Channel Payload at offset +0x0C000 */
		{
			u32 *flag_hdr = (u32 *)(sdev->dma_vaddr + 0x0C000);
			flag_hdr[0] = 0x20;       /* 32 bytes length */
			flag_hdr[1] = 0x78415254; /* 'xART' */
			flag_hdr[2] = 0;          /* xART disabled */
		}

		/*
		 * Method 2: Dynamic Device Tree Manifest Resolution (Upstream Asahi Standard)
		 * Query device tree node for "local-policy-manifest" and "iboot-manifest".
		 * If present in DT, use dynamically. If absent, fall back to extracted Asahi manifests.
		 */
		{
			const u8 *lpol_data = NULL;
			int lpol_len = 0;
			const u8 *ibot_data = NULL;
			int ibot_len = 0;
			bool lpol_from_dt = false;
			bool ibot_from_dt = false;
			u32 *alpo_hdr;
			u32 *ipis_hdr;

			if (sdev->dev && sdev->dev->of_node) {
				lpol_data = of_get_property(sdev->dev->of_node, "local-policy-manifest", &lpol_len);
				if (lpol_data && lpol_len > 0)
					lpol_from_dt = true;

				ibot_data = of_get_property(sdev->dev->of_node, "iboot-manifest", &ibot_len);
				if (ibot_data && ibot_len > 0)
					ibot_from_dt = true;
			}

			if (!lpol_from_dt) {
				lpol_data = asahi_lpol_img4;
				lpol_len = ASAHI_LPOL_LEN;
			}
			if (!ibot_from_dt) {
				ibot_data = asahi_ibot_im4m;
				ibot_len = ASAHI_IBOT_LEN;
			}

			/* Initialize ALPO Channel Payload at offset +0x10000 (Local Policy Manifest) */
			alpo_hdr = (u32 *)(sdev->dma_vaddr + 0x10000);
			alpo_hdr[0] = (u32)lpol_len;
			memcpy(sdev->dma_vaddr + 0x10004, lpol_data, lpol_len);
			dev_info(sdev->dev, "Injected LocalPolicy into ALPO (+0x10000): src=%s len=%d bytes, header=%*phN\n",
				 lpol_from_dt ? "DeviceTree" : "ExtractedFallback",
				 lpol_len, min(8, lpol_len), lpol_data);

			/* Initialize IPIS Channel Payload at offset +0x14000 (iBoot Manifest) */
			ipis_hdr = (u32 *)(sdev->dma_vaddr + 0x14000);
			ipis_hdr[0] = (u32)ibot_len;
			memcpy(sdev->dma_vaddr + 0x14004, ibot_data, ibot_len);
			dev_info(sdev->dev, "Injected iBoot manifest into IPIS (+0x14000): src=%s len=%d bytes, header=%*phN\n",
				 ibot_from_dt ? "DeviceTree" : "ExtractedFallback",
				 ibot_len, min(8, ibot_len), ibot_data);
		}

		dev_info(sdev->dev,
			 "[apple_sep:L1:SHM] Formatted macOS Production 5-ch (0x1c000 bytes, 28 pages) at IOVA 0x%llx\n",
			 sdev->slave_addr);

		{
			int ch_i;
			for (ch_i = 0; ch_i < 6; ch_i++) {
				char tag_str[5];
				u32 t = entries[ch_i].tag;
				tag_str[0] = (char)(t & 0xFF);
				tag_str[1] = (char)((t >> 8) & 0xFF);
				tag_str[2] = (char)((t >> 16) & 0xFF);
				tag_str[3] = (char)((t >> 24) & 0xFF);
				tag_str[4] = '\0';
				dev_info(sdev->dev,
					 "[apple_sep:L1:SHM] Table[%d]: Tag='%s' (0x%08x) Size=0x%08x Offset=0x%08llx\n",
					 ch_i, entries[ch_i].tag ? tag_str : "NULL", entries[ch_i].tag,
					 entries[ch_i].size, entries[ch_i].offset);
			}
			dev_info(sdev->dev, "[apple_sep:L1:SHM] CINP (+0x4000)  Header: Byte0=0x%02x\n",
				 *(u8 *)(sdev->dma_vaddr + 0x4000));
			dev_info(sdev->dev, "[apple_sep:L1:SHM] FLAG (+0xC000)  Header: Len=0x%x Magic=0x%08x Prop=0x%x\n",
				 *(u32 *)(sdev->dma_vaddr + 0xC000), *(u32 *)(sdev->dma_vaddr + 0xC004), *(u32 *)(sdev->dma_vaddr + 0xC008));
			dev_info(sdev->dev, "[apple_sep:L1:SHM] ALPO (+0x10000) Header: Len=%u bytes, Magic=%*phN\n",
				 *(u32 *)(sdev->dma_vaddr + 0x10000), 8, sdev->dma_vaddr + 0x10004);
			dev_info(sdev->dev, "[apple_sep:L1:SHM] IPIS (+0x14000) Header: Len=%u bytes, Magic=%*phN\n",
				 *(u32 *)(sdev->dma_vaddr + 0x14000), 8, sdev->dma_vaddr + 0x14004);
			dev_info(sdev->dev, "[apple_sep:L1:SHM] SCOT (+0x18000) Header: Len=0x%x Data='%.32s'\n",
				 *(u32 *)(sdev->dma_vaddr + 0x18000), (char *)(sdev->dma_vaddr + 0x18004));
		}
	} else if (shm_preset == 1) {
		/*
		 * Clean macOS 3-Channel Layout (20 pages = 0x14000 = 80 KB)
		 * Matches macOS AppleSEPManager::_loadChannelObjectEntries when
		 * /chosen/boot-object-manifests is absent (as under Linux).
		 * Eliminates ALPO/IPIS foreign manifest cryptographic validation failures.
		 *   Channel [CINP]: offset=0x04000, size=0x08000, header=1
		 *   Channel [FLAG]: offset=0x0C000, size=0x04000, xART flags (0x78415254)
		 *   Channel [SCOT]: offset=0x10000, size=0x04000, test data (0x20, "This is my...")
		 *   Channel [null]: offset=0, size=0 (Sentinel Terminator)
		 */
		sdev->shm_total_size = 0x14000;

		entries[0].tag = SEP_TAG_CINP;
		entries[0].size = 0x8000;
		entries[0].offset = 0x4000;

		entries[1].tag = SEP_TAG_FLAG;
		entries[1].size = 0x4000;
		entries[1].offset = 0xc000;

		entries[2].tag = SEP_TAG_SCOT;
		entries[2].size = 0x4000;
		entries[2].offset = 0x10000;

		entries[3].tag = SEP_TAG_NULL;
		entries[3].size = 0;
		entries[3].offset = 0;

		/* CINP Channel (+0x4000): bootStage = 1 (AppleSEPPanicBuffer::_updateBufferEv @ 0xfffffe00099b13bc) */
		*(u8 *)(sdev->dma_vaddr + 0x4000) = 0x01;

		/* FLAG Channel Payload at offset +0x0C000 (xART flags & system properties) */
		{
			u32 *flag_hdr = (u32 *)(sdev->dma_vaddr + 0x0C000);
			memset(sdev->dma_vaddr + 0x0C000, 0, 0x104); /* Clear 260 bytes */
			flag_hdr[0] = 0x20;       /* Length prefix: 32 bytes valid tagged fields */
			flag_hdr[1] = 0x78415254; /* 'xART' */
			flag_hdr[2] = 0;          /* oblit_inprogress = 0 */
			flag_hdr[3] = 0x5345504F; /* 'SEPO' */
			flag_hdr[4] = 0;          /* hardcoded_txm = 0 */
			flag_hdr[5] = 0x66697073; /* 'fips' */
			flag_hdr[6] = 0;          /* fips_mode = 0 */
			flag_hdr[7] = 0x53455044; /* 'SEPD' */
			flag_hdr[8] = 0;          /* debug_flags = 0 */
		}

		/* SCOT Channel Payload at offset +0x10000 */
		scot_hdr = (u32 *)(sdev->dma_vaddr + 0x10000);
		*scot_hdr = 0x20;
		memcpy(sdev->dma_vaddr + 0x10004, "This is my wonderful test data!\0", 32);

		dev_info(sdev->dev,
			 "[apple_sep:L1:SHM] Formatted Clean macOS 3-ch (0x14000 bytes, 20 pages) at IOVA 0x%llx\n",
			 sdev->slave_addr);

		{
			int ch_i;
			for (ch_i = 0; ch_i < 4; ch_i++) {
				char tag_str[5];
				u32 t = entries[ch_i].tag;
				tag_str[0] = (char)(t & 0xFF);
				tag_str[1] = (char)((t >> 8) & 0xFF);
				tag_str[2] = (char)((t >> 16) & 0xFF);
				tag_str[3] = (char)((t >> 24) & 0xFF);
				tag_str[4] = '\0';
				dev_info(sdev->dev,
					 "[apple_sep:L1:SHM] Table[%d]: Tag='%s' (0x%08x) Size=0x%08x Offset=0x%08llx\n",
					 ch_i, entries[ch_i].tag ? tag_str : "NULL", entries[ch_i].tag,
					 entries[ch_i].size, entries[ch_i].offset);
			}
			dev_info(sdev->dev, "[apple_sep:L1:SHM] CINP (+0x4000)  Header: Byte0=0x%02x\n",
				 *(u8 *)(sdev->dma_vaddr + 0x4000));
			dev_info(sdev->dev, "[apple_sep:L1:SHM] FLAG (+0xC000)  Header: Len=0x%x Magic=0x%08x Prop=0x%x\n",
				 *(u32 *)(sdev->dma_vaddr + 0xC000), *(u32 *)(sdev->dma_vaddr + 0xC004), *(u32 *)(sdev->dma_vaddr + 0xC008));
			dev_info(sdev->dev, "[apple_sep:L1:SHM] SCOT (+0x10000) Header: Len=0x%x Data='%.32s'\n",
				 *(u32 *)(sdev->dma_vaddr + 0x10000), (char *)(sdev->dma_vaddr + 0x10004));
		}
	} else {
		/*
		 * Debug 10-Channel Layout (108 pages = 0x6c000 = 432 KB)
		 */
		sdev->shm_total_size = 0x6c000;

		entries[0].tag = SEP_TAG_CINP;
		entries[0].size = 0x8000;
		entries[0].offset = 0x4000;

		entries[1].tag = SEP_TAG_FLAG;
		entries[1].size = 0x1000;
		entries[1].offset = 0xc000;

		entries[2].tag = SEP_TAG_SCOT;
		entries[2].size = 0x24;
		entries[2].offset = 0x10000;

		entries[3].tag = SEP_TAG_CONS;
		entries[3].size = 0x4000;
		entries[3].offset = 0x14000;

		entries[4].tag = SEP_TAG_DBUG;
		entries[4].size = 0x4000;
		entries[4].offset = 0x18000;

		entries[5].tag = SEP_TAG_CORE;
		entries[5].size = 0x2000;
		entries[5].offset = 0x1c000;

		entries[6].tag = SEP_TAG_TRAC;
		entries[6].size = 0x40000;
		entries[6].offset = 0x20000;

		entries[7].tag = SEP_TAG_SDIT;
		entries[7].size = 0x4000;
		entries[7].offset = 0x60000;

		entries[8].tag = SEP_TAG_GRAD;
		entries[8].size = 0x1000;
		entries[8].offset = 0x64000;

		entries[9].tag = SEP_TAG_GOLM;
		entries[9].size = 0x1000;
		entries[9].offset = 0x68000;

		entries[10].tag = SEP_TAG_NULL;
		entries[10].size = 0;
		entries[10].offset = 0;

		scot_hdr = (u32 *)(sdev->dma_vaddr + 0x10000);
		*scot_hdr = 0x20;
		memcpy(sdev->dma_vaddr + 0x10004, "This is my wonderful test data!\0", 32);

		{
			u32 *flag_hdr = (u32 *)(sdev->dma_vaddr + 0x0C000);
			flag_hdr[0] = 0x20;
			flag_hdr[1] = 0x78415254;
			flag_hdr[2] = 0;
		}

		dev_info(sdev->dev, "DART Shared Memory formatted: Debug 10-ch (0x6c000 bytes, 108 pages), CINP(+16K), TRAC(+128K, 256KB), SCOT(+64K)\n");
	}

	flush_dcache_poc(sdev->dma_vaddr, sdev->dma_size);
}

static int sep_send_booter_shmbuf(struct apple_sep_device *sdev)
{
	struct apple_mbox_msg msg;
	u32 page_count = (u32)(sdev->shm_total_size >> 12);
	u32 pfn = use_phys ? (u32)(sdev->dma_phys >> 12) : (u32)(sdev->slave_addr >> 12);

	/*
	 * Exact wire layout verified from macOS ARM64e kernelcache (kernel.development.t6020):
	 * AppleSEPBooter::bootSEP:
	 *   0x22bc4: lsr   x23, x8, #12     ; x23 = size >> 12 (16-bit page count = 28 / 0x1c)
	 *   0x22bc8: strb  wzr, [sp, #0x31] ; Byte 1 = Tag 0x00
	 *   0x22bcc: strh  w23, [sp, #0x32] ; Bytes 2..3 (bits 31:16) = Page Count!
	 *   0x22bf8: lsr   x8,  x0, #12     ; x8  = slaveAddress >> 12 (32-bit PFN = 0x05b4)
	 *   0x22bfc: str   w8,  [sp, #0x34] ; Bytes 4..7 (bits 63:32) = Slave PFN!
	 * AppleSEPManager::_sendMessageGated:
	 *   0x19a84: bfxil w10, w9, #0, #8  ; bits 7:0 = EP (0xFE)
	 *   0x19ab4: and   x8, x25, #...0   ; bits 63:32 = Bytes 4..7 = Slave PFN!
	 *   0x19ab8: orr   x8, x8, w22      ; bits 31:16 = Bytes 2..3 = Page Count!
	 *
	 * Wire Msg0: (((u64)pfn) << 32) | (((u64)page_count) << 16) | 0xFE
	 * For 28 pages (0x1c = 112KB) at IOVA 0x5b4000 (pfn 0x05b4):
	 *   Msg0 = 0x000005b4001c00fe, Msg1 = 0x0
	 */
	msg.msg0 = (((u64)pfn) << 32) |
		   (((u64)page_count) << 16) |
		   APPLE_SEP_EP_BOOT_FAST;
	msg.msg1 = 0;

	dev_info(sdev->dev, "[apple_sep:L2:MBOX] Transmitting Booter Shmbuf (EP 0xFE): Pages=%u (0x%zx bytes), PFN=0x%04x [Msg0:0x%016llx]\n",
		 page_count, sdev->shm_total_size, pfn, msg.msg0);

	return sep_mbox_send(sdev, msg);
}

static int sep_send_timebase_sync(struct apple_sep_device *sdev)
{
	struct apple_mbox_msg msg;
	u64 time_ticks;

	/* 24MHz Continuous Timebase on Endpoint 0xFE
	 * Exact match to AppleSEPBooter::_timebaseUpdateEv:
	 * msg0 = (cntpct_el0 & ~0xFFULL) | APPLE_SEP_EP_BOOT_FAST
	 */
	asm volatile("mrs %0, cntvct_el0" : "=r"(time_ticks));
	msg.msg0 = (time_ticks & ~0xFFULL) | APPLE_SEP_EP_BOOT_FAST;
	msg.msg1 = 0;

	dev_info(sdev->dev, "[apple_sep:L2:MBOX] Transmitting 24MHz Timebase Sync (EP 0xFE): Msg0=0x%016llx (Ticks=%llu)\n",
		 msg.msg0, time_ticks);
	return sep_mbox_send(sdev, msg);
}

static int __maybe_unused sep_send_control_wake(struct apple_sep_device *sdev)
{
	struct apple_mbox_msg msg;

	/* cmsgWAKE (Opcode 0x0E, EP 0x00)
	 * Exact match to AppleSEPManager::_wakeSEPFromNapEv:
	 * msg0 = 0x00000000000e0000ULL
	 */
	msg.msg0 = 0x00000000000e0000ULL;
	msg.msg1 = 0;

	dev_info(sdev->dev, "Transmitting cmsgWAKE (Opcode 0x0E, EP 0x00) [Msg0:0x%016llx]\n", msg.msg0);
	return sep_mbox_send(sdev, msg);
}

static int __maybe_unused sep_send_control_ping(struct apple_sep_device *sdev)
{
	struct apple_mbox_msg msg;

	/* cmsgPING (Opcode 0x11, EP 0x00)
	 * Exact match to AppleSEPControl::cmsgPING
	 */
	msg.msg0 = 0x0000000000110000ULL;
	msg.msg1 = 0;

	dev_info(sdev->dev, "Transmitting cmsgPING (Opcode 0x11, EP 0x00) [Msg0:0x%016llx]\n", msg.msg0);
	return sep_mbox_send(sdev, msg);
}

static int __maybe_unused sep_send_dma_registration(struct apple_sep_device *sdev)
{
	struct apple_mbox_msg msg_in, msg_out;
	u8 page_count = 4; /* 16KB sub-buffer = 4 pages */
	u32 dma_in_pfn = (u32)((sdev->dma_handle + SZ_16K) >> 12);
	u32 dma_out_pfn = (u32)((sdev->dma_handle + SZ_32K) >> 12);
	int ret;

	/* cmsgSET_DMA_IN (0x19) -> Channel 0 ('ALPO') */
	msg_in.msg0 = (((u64)dma_in_pfn) << 32) |
		      (((u64)page_count) << 24) |
		      (0x19ULL << 16) |
		      (0x01ULL << 8) |
		      APPLE_SEP_EP_CONTROL;
	msg_in.msg1 = 0;

	dev_info(sdev->dev, "Transmitting cmsgSET_DMA_IN (Opcode 0x19, EP 0x00) -> ALPO buffer [Msg0:0x%016llx]\n",
		 msg_in.msg0);
	ret = sep_mbox_send(sdev, msg_in);
	if (ret)
		return ret;

	/* cmsgSET_DMA_OUT (0x1A) -> Channel 1 ('SIPI') */
	msg_out.msg0 = (((u64)dma_out_pfn) << 32) |
		       (((u64)page_count) << 24) |
		       (0x1aULL << 16) |
		       (0x02ULL << 8) |
		       APPLE_SEP_EP_CONTROL;
	msg_out.msg1 = 0;

	dev_info(sdev->dev, "Transmitting cmsgSET_DMA_OUT (Opcode 0x1A, EP 0x00) -> SIPI buffer [Msg0:0x%016llx]\n",
		 msg_out.msg0);
	return sep_mbox_send(sdev, msg_out);
}

static void sep_mbox_rx_callback(struct apple_mbox *mbox, struct apple_mbox_msg msg, void *cookie)
{
	struct apple_sep_device *sdev = cookie;
	struct apple_sep_endpoint_driver *client, *tmp;
	u8 ep = msg.msg0 & 0xFF;
	u8 tag = (msg.msg0 >> 8) & 0xFF;
	u8 opcode = (msg.msg0 >> 16) & 0xFF;
	u8 param = (msg.msg0 >> 24) & 0xFF;
	u32 payload = (u32)(msg.msg0 >> 32);
	u32 tx_depth = 0, rx_depth = 0;

	sep_get_fifo_status(sdev, &tx_depth, &rx_depth);
	dev_info(sdev->dev, "[apple_sep:L4:RX] EP=0x%02x(%s) Tag=0x%02x Op=0x%02x(%s) Param=0x%02x Payload=0x%08x [Msg0=0x%016llx] (FIFO TX_D=%u RX_D=%u)\n",
		 ep, sep_ep_name(ep), tag, opcode, sep_op_name(ep, opcode), param, payload, msg.msg0, tx_depth, rx_depth);

	/* Endpoint 0x00: AppleSEPControl runtime events */
	if (ep == APPLE_SEP_EP_CONTROL) {
		if (opcode == 0x0D) {
			dev_info(sdev->dev, "****************************************************************\n");
			dev_info(sdev->dev, "*** [apple_sep:L4:RX] SUCCESS! sepOS is ALIVE in active runtime! ***\n");
			dev_info(sdev->dev, "*** Received cmsgOS_ACTIVE (Opcode 0x0D on EP 0x00)!          ***\n");
			dev_info(sdev->dev, "****************************************************************\n");
			sdev->os_active = true;
			sdev->os_state = SEP_OS_ACTIVE;
			sep_update_status(sdev, 0);

			mutex_lock(&sep_drivers_lock);
			list_for_each_entry_safe(client, tmp, &sep_endpoint_drivers, node) {
				if (client->probe) {
					dev_info(sdev->dev, "[apple_sep:L4:RX] Activating client driver '%s' for SEP endpoint 0x%02x\n",
						 client->name, client->endpoint);
					client->probe(sdev);
				}
			}
			mutex_unlock(&sep_drivers_lock);
		} else if (opcode == 0x0F || opcode == 0x15 || opcode == 0x11 || opcode == 0x12) {
			dev_info(sdev->dev, "[apple_sep:L4:RX] Received Control event Op=0x%02x (%s)\n", opcode, sep_op_name(ep, opcode));
			sdev->os_active = true;
			sdev->os_state = SEP_OS_ACTIVE;
			sep_update_status(sdev, 0);
		} else {
			dev_info(sdev->dev, "[apple_sep:L4:RX] Received unexpected Control Op=0x%02x (%s)\n", opcode, sep_op_name(ep, opcode));
		}
		return;
	}

	/* Endpoint 0xFE / 0xFF booter messages */
	if (ep == APPLE_SEP_EP_BOOT_FAST || ep == APPLE_SEP_EP_BOOT_ROM) {
		sdev->booter_reply_received = true;
		dev_info(sdev->dev, "Booter RX EP=0x%02x Tag=0x%02x Op=0x%02x Param=0x%02x Payload=0x%08x [Msg0=0x%016llx]\n",
			 ep, tag, opcode, param, payload, msg.msg0);

		/*
		 * Op=0xD2 on EP=0xFF: SEPROM/sepOS requests DMA shmbuf location.
		 * This is the reactive trigger observed in the upstream Asahi Linux
		 * sep.rs driver (SepReceiveWork::run). When SEP sends 0xD2, it expects
		 * the AP to respond with the shmbuf address on EP=0xFE.
		 *
		 * Verified in disassembly:
		 *   ffff8000808c896c: cmp w8, #0xd2
		 *   ffff8000808c8970: ldp x1, x2, [x22, #96]   ; get DMA region
		 *   ffff8000808c8a48: mov w1, #0xfe             ; EP=0xFE
		 *   ffff8000808c8a50: movk w1, #0x18, lsl #16   ; 24 pages
		 */
		if (ep == APPLE_SEP_EP_BOOT_ROM && opcode == 0xD2) {
			int shm_ret;
			dev_info(sdev->dev,
				 ">>> SEP sent Op=0xD2 (shmbuf request) — sending shmbuf on EP=0xFE reactively\n");
			sdev->d2_received = true;

			if (!sdev->dma_vaddr) {
				dev_warn(sdev->dev, "D2: DMA buffer not ready yet, cannot respond\n");
				return;
			}

			sep_format_shared_memory(sdev);
			sdev->shm_state = SEP_SHM_FORMATTED;

			shm_ret = sep_send_booter_shmbuf(sdev);
			if (shm_ret) {
				dev_err(sdev->dev, "D2 reactive shmbuf send failed: %d\n", shm_ret);
				sdev->shm_state = SEP_SHM_FAILED;
			} else {
				sdev->shm_state = SEP_SHM_REGISTERED;
				sdev->shmbuf_sent = true;
				dev_info(sdev->dev, "D2 reactive shmbuf sent — awaiting cmsgOS_ACTIVE on EP=0x00\n");
			}
			return;
		}

		/* Op=0x6C: SEP resumed from RAM (AppleSEPBooter::_bootAction @ 0x21bbc) */
		if (opcode == 0x6C) {
			dev_info(sdev->dev, ">>> [apple_sep:L3:BOOT] SEP replied Op=0x6C (SEP resumed from RAM) — warm boot accepted!\n");
			sdev->booter_reply_received = true;
		}

		/* Op=0x6A: SEP accepted IMG4 firmware (pre-active ack in cold boot chain) */
		if (opcode == 0x6A || opcode == 0x75) {
			dev_info(sdev->dev, "SEP boot ACK 0x%02x — cold boot chain acknowledged\n", opcode);
		}
		return;
	}

	/* Endpoint 0xFD: AppleSEPDiscovery service announcements */
	if (ep == APPLE_SEP_EP_DISCOVERY) {
		u8 target_ep = param;
		u32 fourcc = payload;
		char fcc_str[5] = { (char)(fourcc), (char)(fourcc >> 8), (char)(fourcc >> 16), (char)(fourcc >> 24), '\0' };

		sep_dbg(sdev, "Discovery Announcement: EP=0x%02x FourCC='%s' (0x%08x)\n",
			target_ep, fcc_str, fourcc);

		mutex_lock(&sep_drivers_lock);
		list_for_each_entry_safe(client, tmp, &sep_endpoint_drivers, node) {
			if (client->endpoint == target_ep && client->probe) {
				sep_dbg(sdev, "Binding client driver '%s' to discovered endpoint 0x%02x\n",
					client->name, target_ep);
				client->probe(sdev);
			}
		}
		mutex_unlock(&sep_drivers_lock);
		return;
	}

	/* Route message to registered client driver for this endpoint */
	mutex_lock(&sep_drivers_lock);
	list_for_each_entry_safe(client, tmp, &sep_endpoint_drivers, node) {
		if (client->endpoint == ep && client->rx_callback) {
			client->rx_callback(sdev, msg);
			break;
		}
	}
	mutex_unlock(&sep_drivers_lock);
}

int apple_sep_register_driver(struct apple_sep_endpoint_driver *drv)
{
	if (!drv)
		return -EINVAL;

	mutex_lock(&sep_drivers_lock);
	list_add_tail(&drv->node, &sep_endpoint_drivers);
	pr_info("Registered SEP endpoint driver '%s' (EP 0x%02x)\n", drv->name, drv->endpoint);

	/* If SEP is already active, call probe immediately */
	if (g_sep_dev && g_sep_dev->os_active && drv->probe) {
		sep_dbg(g_sep_dev, "Probing '%s' on already-active SEP bus...\n", drv->name);
		drv->probe(g_sep_dev);
	}
	mutex_unlock(&sep_drivers_lock);

	return 0;
}
EXPORT_SYMBOL_GPL(apple_sep_register_driver);

void apple_sep_unregister_driver(struct apple_sep_endpoint_driver *drv)
{
	if (!drv)
		return;

	mutex_lock(&sep_drivers_lock);
	if (g_sep_dev && drv->remove)
		drv->remove(g_sep_dev);
	list_del(&drv->node);
	pr_info("Unregistered SEP endpoint driver '%s'\n", drv->name);
	mutex_unlock(&sep_drivers_lock);
}
EXPORT_SYMBOL_GPL(apple_sep_unregister_driver);

static void sep_init_work_handler(struct work_struct *work)
{
	struct apple_sep_device *sdev = container_of(work, struct apple_sep_device, init_work);
	int i, poll_i, ret;
	u32 rx_wptr_before, rx_wptr_after;
	u8 wptr_val, rptr_val;

	/* ── SANITY: Read FIFO state at work handler entry ──────────────────── */
	{
		u32 rx_reg = readl(sdev->mbox->regs + 0x114);
		sep_decode_fifo(rx_reg, &wptr_val, &rptr_val, NULL, NULL, NULL);
		dev_info(sdev->dev,
			 "[INIT] Work handler started — RX FIFO WPTR=%u RPTR=%u (delta=%u pending messages from SEP)\n",
			 wptr_val, rptr_val, (u8)((wptr_val - rptr_val) & 0xF));
		rx_wptr_before = wptr_val;
	}

	/* ── Check if iBoot already booted sepOS (scan TX ring at 0x150) ───── */
	for (i = 8; i < 16; i++) {
		u32 ack = readl(sdev->mbox->regs + 0x150 + (i * 16));
		if ((ack & 0xFFFF00FF) == 0x006a00ff || (ack & 0xFFFF00FF) == 0x007500ff) {
			sdev->dram_booted = true;
			sdev->boot_stage = SEP_BOOT_WARM_IBOOT;
			break;
		}
	}

	if (!sdev->dram_booted) {
		sdev->boot_stage = SEP_BOOT_COLD_NOT_BOOTED;
		sep_update_status(sdev, -ENODEV);
		dev_warn(sdev->dev, "sepOS not detected in DRAM — cold boot path not enabled.\n");
		return;
	}

	/* ── PHASE 1: Passive drain (50ms) ──────────────────────────────────── *
	 * Drain any messages SEP sent before our IRQ was registered.            *
	 * cmsgOS_ACTIVE may already be in the FIFO.                             */
	dev_info(sdev->dev, "[PHASE-1] Passive poll — draining any pending SEP messages\n");
	for (poll_i = 0; poll_i < 5; poll_i++) {
		apple_mbox_poll(sdev->mbox);
		if (sdev->os_active) {
			dev_info(sdev->dev, "[PHASE-1] cmsgOS_ACTIVE received at drain+%d ms! SEP already active.\n",
				 poll_i * 10);
			goto active;
		}
		msleep(10);
	}

	{
		u32 rx_reg = readl(sdev->mbox->regs + 0x114);
		sep_decode_fifo(rx_reg, &wptr_val, &rptr_val, NULL, NULL, NULL);
		rx_wptr_after = wptr_val;
		dev_info(sdev->dev,
			 "[PHASE-1] After drain: WPTR=%u RPTR=%u (drained %u messages)\n",
			 wptr_val, rptr_val, (u8)((rx_wptr_after - rx_wptr_before) & 0xF));
	}

	/* ── PHASE 2: Pristine macOS Warm-Boot Shmbuf Registration ─────────── *
	 * Matches AppleSEPBooter::bootSEP (is_resume=true) in XNU kernelcache:  *
	 * 1. Format contiguous shared memory channels.                          *
	 * 2. Transmit booter shmbuf on EP=0xFE (Tag=0x01).                      *
	 * 3. Transmit 24MHz continuous timebase sync on EP=0xFE.                *
	 * 4. Enter passive wait for sepOS to emit cmsgOS_ACTIVE on EP=0x00.     */
	dev_info(sdev->dev, "[PHASE-2] Warm-attach: formatting + sending booter shmbuf on EP=0xFE\n");
	sep_format_shared_memory(sdev);
	sdev->shm_state = SEP_SHM_FORMATTED;

	ret = sep_send_booter_shmbuf(sdev);
	if (ret) {
		sdev->shm_state = SEP_SHM_FAILED;
		sep_update_status(sdev, ret);
		return;
	}
	sdev->shm_state = SEP_SHM_REGISTERED;
	sdev->shmbuf_sent = true;

	/*
	 * ASC Wrapper Hardware Core Wake Strobe (AppleASCWrapV4::_generateNMIEv @ 0xfffffe0008cc60f8)
	 * Wakes sepOS CPU core immediately from WFI low-power nap state so that it
	 * drains the mailbox FIFO and parses the booter shmbuf without delay.
	 */
	if (sdev->wrapper_base) {
		writel(0x00000010, sdev->wrapper_base + 0x1004);
		writel(0x00000001, sdev->wrapper_base + 0x1014);
		dev_info(sdev->dev, "[apple_sep:L2:MBOX] Fired ASC Core Wake Strobe (+0x1004=0x10, +0x1014=0x1)\n");
	}

	/* 24MHz Continuous Timebase Sync (AppleSEPBooter::_timebaseUpdateEv) */
	if (send_tb) {
		ret = sep_send_timebase_sync(sdev);
		if (ret) {
			sdev->tb_state = SEP_TB_FAILED;
			sep_update_status(sdev, ret);
			return;
		}
		sdev->tb_state = SEP_TB_SYNCED;
	} else {
		sdev->tb_state = SEP_TB_SYNCED;
		dev_info(sdev->dev, "Skipping Timebase Sync on EP=0xFE\n");
	}

	/*
	 * In macOS warm boot, AppleSEPManager::_bootSEP enters a pure passive wait
	 * (commandSleep) waiting for sepOS to emit cmsgOS_ACTIVE (Op=0x0D on EP=0x00).
	 * Unsolicited messages on EP 0x00 (such as cmsgWAKE 0x0E or cmsgPING 0x11)
	 * violate the state machine and wedge the coprocessor dispatcher.
	 * Only send if explicitly requested via module parameter send_wake=1.
	 */
	if (send_wake) {
		msleep(10);
		ret = sep_send_control_wake(sdev);
		if (ret)
			dev_warn(sdev->dev, "cmsgWAKE send failed: %d\n", ret);
	}

	/* ── PHASE 3: Extended passive wait ─────────────────────────────────── *
	 * Wait up to 180 s for cmsgOS_ACTIVE (Op=0x0D) on EP=0x00.             *
	 * sepOS processes the 28-page shmbuf, mounts channels, validates DER   *
	 * manifests, calibrates hardware, and autonomously emits cmsgOS_ACTIVE. *
	 * Matching macOS XNU IOCommandGate::commandSleep: strictly passive.     */
	dev_info(sdev->dev, "[PHASE-3] Pure passive wait (up to 180 s) for cmsgOS_ACTIVE (Op=0x0D) on EP=0x00\n");
	sdev->os_state = SEP_OS_POLLING_HANDSHAKE;
	sep_update_status(sdev, 0);

	for (poll_i = 0; poll_i < 1800; poll_i++) {
		apple_mbox_poll(sdev->mbox);
		if (sdev->os_active)
			break;

		/* Every 5 s, log a heartbeat with current FIFO state */
		if (poll_i > 0 && (poll_i % 50) == 0) {
			u32 tx_reg = readl(sdev->mbox->regs + 0x110);
			u32 rx_reg = readl(sdev->mbox->regs + 0x114);
			u8 tx_w = 0, tx_r = 0, rx_w = 0, rx_r = 0;
			u32 tx_d = 0, rx_d = 0;
			sep_decode_fifo(tx_reg, &tx_w, &tx_r, &tx_d, NULL, NULL);
			sep_decode_fifo(rx_reg, &rx_w, &rx_r, &rx_d, NULL, NULL);
			dev_info(sdev->dev,
				 "[PHASE-3] Still waiting at %d s — TX[W=%u R=%u D=%u] RX[W=%u R=%u D=%u] D2=%d SHM_SENT=%d\n",
				 poll_i / 10, tx_w, tx_r, tx_d, rx_w, rx_r, rx_d,
				 sdev->d2_received, sdev->shmbuf_sent);
		}

		msleep(100);
	}

active:
	if (sdev->os_active) {
		sdev->os_state = SEP_OS_ACTIVE;
		sep_update_status(sdev, 0);
	} else {
		sdev->os_state = SEP_OS_TIMEOUT;
		sep_update_status(sdev, -ETIMEDOUT);
	}
}


static ssize_t shmbuf_dump_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	struct apple_sep_device *sdev = dev_get_drvdata(dev);
	struct apple_sep_channel_entry *entries;
	int len = 0;
	int i, ch;
	u32 *words;
	unsigned long p, end;

	if (!sdev)
		sdev = g_sep_dev;
	if (!sdev || !sdev->dma_vaddr)
		return -EINVAL;

	/* Invalidate data cache to see physical DMA writes from SEP */
	p = (unsigned long)sdev->dma_vaddr;
	end = p + sdev->dma_size;
	while (p < end) {
		asm volatile("dc civac, %0" : : "r" (p) : "memory");
		p += 64;
	}
	asm volatile("dsb sy; isb" : : : "memory");

	words = (u32 *)sdev->dma_vaddr;
	entries = (struct apple_sep_channel_entry *)sdev->dma_vaddr;
	len += scnprintf(buf + len, PAGE_SIZE - len,
			 "=== DART Shared Memory Buffer (Preset %d, IOVA=0x%08x, Size=%zu KB, Pages=%zu) ===\n",
			 shm_preset, (u32)(sdev->slave_addr ? sdev->slave_addr : sdev->dma_handle),
			 sdev->shm_total_size / 1024, sdev->shm_total_size >> 12);

	/* Scan registered channels for activity */
	for (ch = 0; ch < 16 && entries[ch].tag != 0 && entries[ch].tag != SEP_TAG_NULL; ch++) {
		u32 tag = entries[ch].tag;
		u32 offset = (u32)entries[ch].offset;
		u32 size = entries[ch].size;
		char tag_str[5] = { (char)(tag >> 24), (char)(tag >> 16), (char)(tag >> 8), (char)(tag), '\0' };
		u32 start_word = offset / 4;
		u32 num_words = size / 4;
		u32 nonzero = 0;
		u32 first_nz_idx = 0;

		if (offset + size > sdev->dma_size)
			continue;

		for (i = 0; i < num_words; i++) {
			/* Skip payloads we initialized in SCOT / FLAG / ALPO / IPIS */
			if (tag == SEP_TAG_SCOT && i < 16)
				continue;
			if (tag == SEP_TAG_FLAG && i < 8)
				continue;
			if (tag == SEP_TAG_ALPO && i < (ASAHI_LPOL_LEN / 4 + 2))
				continue;
			if (tag == SEP_TAG_IPIS && i < (ASAHI_IBOT_LEN / 4 + 2))
				continue;
			if (words[start_word + i] != 0) {
				if (nonzero == 0)
					first_nz_idx = i;
				nonzero++;
			}
		}

		len += scnprintf(buf + len, PAGE_SIZE - len,
				 "Channel [%s] (0x%08x): offset=0x%05x size=0x%05x nonzero_dwords=%u (hdr=0x%08x)\n",
				 tag_str, tag, offset, size, nonzero, words[start_word]);

		if (nonzero > 0 && len < PAGE_SIZE - 256) {
			u32 dump_idx = start_word + first_nz_idx;
			len += scnprintf(buf + len, PAGE_SIZE - len,
					 "  First non-zero @ +0x%05x: %08x %08x %08x %08x\n",
					 (dump_idx * 4), words[dump_idx], words[dump_idx+1],
					 words[dump_idx+2], words[dump_idx+3]);
		}
	}

	return len;
}
static ssize_t status_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	struct apple_sep_device *sdev = dev_get_drvdata(dev);
	u32 tx_depth = 0, rx_depth = 0;
	u32 tx_110 = 0, rx_114 = 0;
	u8 tx_wptr = 0, tx_rptr = 0, rx_wptr = 0, rx_rptr = 0;

	if (!sdev)
		sdev = g_sep_dev;
	if (!sdev)
		return -EINVAL;

	if (sdev->mbox && sdev->mbox->regs) {
		tx_110 = readl(sdev->mbox->regs + 0x110);
		rx_114 = readl(sdev->mbox->regs + 0x114);
		sep_decode_fifo(tx_110, &tx_wptr, &tx_rptr, &tx_depth, NULL, NULL);
		sep_decode_fifo(rx_114, &rx_wptr, &rx_rptr, &rx_depth, NULL, NULL);
	}

	return scnprintf(buf, PAGE_SIZE,
			 "%s\n"
			 "Driver Version: %s\n"
			 "Diagnostic Code: SEP-B%d-S%d-T%d-O%d-E%02d\n"
			 "Mailbox FIFO: TX_110=0x%08x (WPTR=%u RPTR=%u depth=%u) | RX_114=0x%08x (WPTR=%u RPTR=%u depth=%u)\n"
			 "DART Buffer: IOVA=%pad, Size=%zu KB\n",
			 sdev->status_str,
			 APPLE_SEP_VERSION,
			 sdev->boot_stage, sdev->shm_state, sdev->tb_state, sdev->os_state,
			 (sdev->last_error < 0) ? -sdev->last_error : sdev->last_error,
			 tx_110, tx_wptr, tx_rptr, tx_depth,
			 rx_114, rx_wptr, rx_rptr, rx_depth,
			 &sdev->dma_handle, sdev->dma_size / 1024);
}
static DEVICE_ATTR_RO(status);

static ssize_t version_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	return scnprintf(buf, PAGE_SIZE, "%s\n", APPLE_SEP_VERSION);
}
static DEVICE_ATTR_RO(version);

static ssize_t mailbox_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	struct apple_sep_device *sdev = dev_get_drvdata(dev);
	int len = 0;
	int i;
	u32 tx_110 = 0, rx_114 = 0;
	u8 tx_w = 0, tx_r = 0, rx_w = 0, rx_r = 0;
	u32 tx_d = 0, rx_d = 0;
	bool tx_e = false, tx_f = false, rx_e = false, rx_f = false;

	if (!sdev)
		sdev = g_sep_dev;
	if (!sdev || !sdev->mbox || !sdev->mbox->regs)
		return -EINVAL;

	tx_110 = readl(sdev->mbox->regs + 0x110);
	rx_114 = readl(sdev->mbox->regs + 0x114);
	sep_decode_fifo(tx_110, &tx_w, &tx_r, &tx_d, &tx_e, &tx_f);
	sep_decode_fifo(rx_114, &rx_w, &rx_r, &rx_d, &rx_e, &rx_f);

	len += scnprintf(buf + len, PAGE_SIZE - len, "=== ASC Mailbox Hardware Registers ===\n");
	len += scnprintf(buf + len, PAGE_SIZE - len, "TX FIFO (0x110): 0x%08x [WPTR=%u, RPTR=%u, Depth=%u, Empty=%d, Full=%d]\n",
			 tx_110, tx_w, tx_r, tx_d, tx_e, tx_f);
	len += scnprintf(buf + len, PAGE_SIZE - len, "RX FIFO (0x114): 0x%08x [WPTR=%u, RPTR=%u, Depth=%u, Empty=%d, Full=%d]\n",
			 rx_114, rx_w, rx_r, rx_d, rx_e, rx_f);
	len += scnprintf(buf + len, PAGE_SIZE - len, "IRQ Status (0x81c): 0x%08x | IRQ Enable (0x83c): 0x%08x\n",
			 readl(sdev->mbox->regs + 0x81c), readl(sdev->mbox->regs + 0x83c));
	len += scnprintf(buf + len, PAGE_SIZE - len, "--- Boot Reply Ring Buffer (+0x150) ---\n");
	for (i = 0; i < 16; i++) {
		len += scnprintf(buf + len, PAGE_SIZE - len, "  [%02d]: 0x%08x 0x%08x 0x%08x 0x%08x\n",
				 i,
				 readl(sdev->mbox->regs + 0x150 + i * 16 + 0),
				 readl(sdev->mbox->regs + 0x150 + i * 16 + 4),
				 readl(sdev->mbox->regs + 0x150 + i * 16 + 8),
				 readl(sdev->mbox->regs + 0x150 + i * 16 + 12));
	}
	return len;
}
static DEVICE_ATTR_RO(mailbox);
static DEVICE_ATTR_RO(shmbuf_dump);

static ssize_t send_store(struct device *dev, struct device_attribute *attr, const char *buf, size_t count)
{
	struct apple_sep_device *sdev = dev_get_drvdata(dev);
	struct apple_mbox_msg msg = {0};
	u64 msg0 = 0, msg1 = 0;
	int ret, i;

	if (!sdev)
		sdev = g_sep_dev;
	if (!sdev || !sdev->mbox)
		return -ENODEV;

	if (sscanf(buf, "%llx %llx", &msg0, &msg1) < 1)
		return -EINVAL;

	msg.msg0 = msg0;
	msg.msg1 = msg1;

	dev_info(sdev->dev, "[SYSFS-TX] Transmitting Msg0: 0x%016llx Msg1: 0x%016llx\n", msg.msg0, (u64)msg.msg1);
	ret = sep_mbox_send(sdev, msg);
	if (ret) {
		dev_err(sdev->dev, "[SYSFS-TX] Mailbox send returned error %d\n", ret);
		return ret;
	}

	for (i = 0; i < 50; i++) {
		apple_mbox_poll(sdev->mbox);
		msleep(10);
	}

	return count;
}
static DEVICE_ATTR_WO(send);

static ssize_t preset_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	return scnprintf(buf, PAGE_SIZE, "Preset: %d\n", shm_preset);
}

static ssize_t preset_store(struct device *dev, struct device_attribute *attr, const char *buf, size_t count)
{
	struct apple_sep_device *sdev = dev_get_drvdata(dev);
	int val, ret, i;

	if (!sdev)
		sdev = g_sep_dev;
	if (!sdev)
		return -ENODEV;

	if (kstrtoint(buf, 0, &val) < 0)
		return -EINVAL;

	shm_preset = val;
	sep_format_shared_memory(sdev);
	dev_info(sdev->dev, "Re-formatted shared memory with preset %d\n", shm_preset);

	ret = sep_send_booter_shmbuf(sdev);
	if (ret)
		dev_err(sdev->dev, "Failed to re-send booter shmbuf: %d\n", ret);

	if (send_tb) {
		ret = sep_send_timebase_sync(sdev);
		if (ret)
			dev_err(sdev->dev, "Failed to re-send timebase sync: %d\n", ret);
	}

	for (i = 0; i < 50; i++) {
		apple_mbox_poll(sdev->mbox);
		msleep(10);
	}

	return count;
}
static DEVICE_ATTR_RW(preset);

static struct attribute *apple_sep_attrs[] = {
	&dev_attr_version.attr,
	&dev_attr_status.attr,
	&dev_attr_mailbox.attr,
	&dev_attr_shmbuf_dump.attr,
	&dev_attr_send.attr,
	&dev_attr_preset.attr,
	NULL,
};
ATTRIBUTE_GROUPS(apple_sep);

static int apple_sep_probe(struct platform_device *pdev)
{
	struct apple_sep_device *sdev;
	struct device_node *mbox_np;
	struct platform_device *mbox_pdev = NULL;
	int ret;

	sdev = devm_kzalloc(&pdev->dev, sizeof(*sdev), GFP_KERNEL);
	if (!sdev)
		return -ENOMEM;

	sdev->dev = &pdev->dev;
	platform_set_drvdata(pdev, sdev);
	mutex_init(&sdev->lock);

	/* Bind device tree node /soc/sep@396400000 */
	if (!pdev->dev.of_node)
		pdev->dev.of_node = of_find_node_by_path("/soc/sep@396400000");

	dev_pm_domain_attach(&pdev->dev, true);
	pm_runtime_enable(&pdev->dev);
	ret = pm_runtime_resume_and_get(&pdev->dev);
	if (ret < 0) {
		dev_err(&pdev->dev, "Failed to power on SEP PMGR domain!\n");
		pm_runtime_disable(&pdev->dev);
		return ret;
	}
	dev_info(&pdev->dev, "SEP PMGR power domain active\n");

	/* Map ASC MMIO wrapper registers (0x396400000, size 0x2000) for Core Wake Strobe */
	sdev->wrapper_base = devm_ioremap(&pdev->dev, 0x396400000ULL, 0x2000);
	if (!sdev->wrapper_base)
		dev_warn(&pdev->dev, "Failed to map ASC wrapper registers at 0x396400000; wake strobe disabled\n");
	else
		dev_info(&pdev->dev, "Mapped ASC MMIO wrapper registers at 0x396400000 (vaddr=%px)\n", sdev->wrapper_base);

	/* Connect Mailbox */
	mbox_np = of_find_node_by_path("/soc/mbox@396408000");
	if (mbox_np) {
		mbox_pdev = of_find_device_by_node(mbox_np);
		of_node_put(mbox_np);
	}
	if (mbox_pdev) {
		sdev->mbox = platform_get_drvdata(mbox_pdev);
		device_link_add(&pdev->dev, &mbox_pdev->dev, DL_FLAG_PM_RUNTIME);
	}
	if (!sdev->mbox) {
		dev_info(&pdev->dev, "Waiting for apple_mbox to probe (deferring)...\n");
		return -EPROBE_DEFER;
	}

	sdev->mbox->rx = sep_mbox_rx_callback;
	sdev->mbox->cookie = sdev;
	ret = apple_mbox_start(sdev->mbox);
	if (ret) {
		dev_err(&pdev->dev, "Failed to start mailbox\n");
		return ret;
	}

	/*
	 * Drain any messages sitting in the RX FIFO immediately after mbox_start.
	 * cmsgOS_ACTIVE (Op=0x0D on EP=0x00) may have arrived before our IRQ was
	 * registered, or between the in-tree sep.rs probe failure (at 0.617s) and
	 * our probe.  apple_mbox_poll reads the FIFO directly under spinlock so
	 * it works even if the IRQ edge was already seen and missed.
	 */
	{
		u32 rx_reg = readl(sdev->mbox->regs + 0x114);
		u8 wp = (rx_reg >> 8) & 0xF;
		u8 rp = (rx_reg >> 12) & 0xF;
		int pending = (int)((u8)((wp - rp) & 0xF));
		dev_info(&pdev->dev,
			 "Probe: mbox_start done — RX FIFO WPTR=%u RPTR=%u depth=%d; draining\n",
			 wp, rp, pending);
		/* Poll enough times to drain all pending messages */
		if (pending > 0) {
			int drain_i;
			for (drain_i = 0; drain_i < pending + 2; drain_i++)
				apple_mbox_poll(sdev->mbox);
			dev_info(&pdev->dev, "Probe: drained %d RX FIFO messages\n", pending);
		}
	}

	/* Set shared memory size and allocate DMA buffer */
	if (shm_preset == 0)
		sdev->shm_total_size = 0x1c000; /* macOS Production: 28 pages = 112 KB */
	else if (shm_preset == 1)
		sdev->shm_total_size = 0x14000; /* Minimal: 20 pages = 80 KB */
	else
		sdev->shm_total_size = 0x6c000; /* Debug: 108 pages = 432 KB */

	sdev->dma_size = (shm_preset == 2) ? SZ_512K : SZ_128K;

	/*
	 * Allocate physically contiguous DRAM pages for SEP Shared Memory Buffer.
	 * Using alloc_pages guarantees physical contiguity across all 128KB (8x 16KB pages),
	 * eliminating the non-contiguous page fragmentation caused by dma_alloc_coherent.
	 * This ensures that DART Stream 0 IOVA 0x005b4000 maps 1:1 to the exact physical
	 * addresses written by the CPU direct map (sdev->dma_vaddr).
	 */
	sdev->alloc_order = get_order(sdev->dma_size);
	sdev->dma_pages = alloc_pages(GFP_KERNEL | __GFP_ZERO, sdev->alloc_order);
	if (!sdev->dma_pages) {
		dev_err(&pdev->dev, "Failed to allocate contiguous physical memory (size 0x%zx, order %u)\n",
			sdev->dma_size, sdev->alloc_order);
		apple_mbox_stop(sdev->mbox);
		return -ENOMEM;
	}

	sdev->dma_vaddr = page_address(sdev->dma_pages);
	sdev->dma_phys = page_to_phys(sdev->dma_pages);
	sdev->slave_addr = 0x005b4000;

	{
		struct iommu_domain *domain = iommu_get_domain_for_dev(&pdev->dev);
		void __iomem *dart_base = ioremap(0x394ac0000ULL, 0x1000);

		if (domain) {
			int map_ret = iommu_map(domain, sdev->slave_addr, sdev->dma_phys,
						sdev->dma_size, IOMMU_READ | IOMMU_WRITE | IOMMU_CACHE, GFP_KERNEL);
			if (!map_ret) {
				sdev->mapped_at_slave_addr = true;
				dev_info(&pdev->dev, "Mapped contiguous DART shared memory at retail macOS IOVA 0x%llx (size 0x%zx, phys 0x%llx, cacheable)\n",
					 sdev->slave_addr, sdev->dma_size, (u64)sdev->dma_phys);
			} else {
				dev_err(&pdev->dev, "Failed to map contiguous memory at IOVA 0x%llx: %d\n",
					sdev->slave_addr, map_ret);
			}
		}

		dev_info(&pdev->dev, "Allocated Contiguous DART Buffer: SlaveAddr=0x%llx, Phys=0x%llx, Vaddr=%px (Order=%u, Domain=%px)\n",
			 sdev->slave_addr, (u64)sdev->dma_phys, sdev->dma_vaddr, sdev->alloc_order, domain);

		if (dart_base) {
			u32 r0 = readl(dart_base + 0x00);
			u32 r4 = readl(dart_base + 0x04);
			u32 r30 = readl(dart_base + 0x30);
			u32 r34 = readl(dart_base + 0x34);
			u32 r80 = readl(dart_base + 0x80);
			u32 r1000 = readl(dart_base + 0x1000);
			u32 r1400 = readl(dart_base + 0x1400);
			dev_info(&pdev->dev, "DART @ 0x394ac0000: params1=0x%08x params2=0x%08x config=0x%08x status=0x%08x tlb=0x%08x sid0_cfg(0x1000)=0x%08x sid0_ttbr(0x1400)=0x%08x\n",
				 r0, r4, r30, r34, r80, r1000, r1400);
			iounmap(dart_base);
		}
	}

	g_sep_dev = sdev;

	/* Run initialization asynchronously */
	INIT_WORK(&sdev->init_work, sep_init_work_handler);
	schedule_work(&sdev->init_work);

	dev_info(&pdev->dev, "Apple SEP Core bus driver v%s initialized\n", APPLE_SEP_VERSION);
	return 0;
}

static void apple_sep_remove(struct platform_device *pdev)
{
	struct apple_sep_device *sdev = platform_get_drvdata(pdev);

	cancel_work_sync(&sdev->init_work);
	if (sdev->mapped_at_slave_addr) {
		struct iommu_domain *domain = iommu_get_domain_for_dev(&pdev->dev);
		if (domain)
			iommu_unmap(domain, sdev->slave_addr, sdev->dma_size);
		sdev->mapped_at_slave_addr = false;
	}
	if (sdev->dma_pages) {
		__free_pages(sdev->dma_pages, sdev->alloc_order);
		sdev->dma_pages = NULL;
		sdev->dma_vaddr = NULL;
	}
	if (sdev->mbox)
		apple_mbox_stop(sdev->mbox);

	pm_runtime_put_sync(&pdev->dev);
	pm_runtime_disable(&pdev->dev);
	g_sep_dev = NULL;
}

static const struct of_device_id apple_sep_of_match[] = {
	{ .compatible = "apple,sep" },
	{ }
};
MODULE_DEVICE_TABLE(of, apple_sep_of_match);

static struct platform_driver apple_sep_driver = {
	.probe = apple_sep_probe,
	.remove = apple_sep_remove,
	.driver = {
		.name = "apple-sep",
		.of_match_table = apple_sep_of_match,
		.groups = apple_sep_groups,
		.dev_groups = apple_sep_groups,
	},
};
module_platform_driver(apple_sep_driver);

MODULE_AUTHOR("Antigravity Authors");
MODULE_DESCRIPTION("Apple Silicon Secure Enclave Processor (SEP) Core Bus Driver");
MODULE_VERSION(APPLE_SEP_VERSION);
MODULE_LICENSE("GPL v2");
