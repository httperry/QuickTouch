/* SPDX-License-Identifier: GPL-2.0-only */
/*
 * Apple Silicon Secure Enclave Processor (SEP) Core Bus Interface
 *
 * Copyright (C) 2026 Antigravity Authors
 */

#ifndef _APPLE_SEP_H
#define _APPLE_SEP_H

#include <linux/types.h>
#include <linux/device.h>
#include <linux/soc/apple/mailbox.h>

/* Well-known SEP Endpoint IDs */
#define APPLE_SEP_EP_CONTROL       0x00 /* AppleSEPControl: DMA and runtime management */
#define APPLE_SEP_EP_MESA          0x04 /* AppleMesaSEPDriver: Fingerprint/Biometrics */
#define APPLE_SEP_EP_DISCOVERY     0xFD /* AppleSEPDiscovery: Service announcements */
#define APPLE_SEP_EP_BOOT_FAST     0xFE /* AppleSEPBooter: Fast warm-boot & timebase */
#define APPLE_SEP_EP_BOOT_ROM      0xFF /* AppleSEPBooter: Cold boot ROM commands */

/* FourCC Service Identifiers */
#define APPLE_SEP_FOURCC_MESA      0x6D657361 /* 'mesa' */
#define APPLE_SEP_FOURCC_CNTL      0x636E746C /* 'cntl' */
#define APPLE_SEP_FOURCC_DISC      0x64697363 /* 'disc' */
#define APPLE_SEP_FOURCC_BOOT      0x626F6F74 /* 'boot' */

struct apple_sep_device;

/**
 * struct apple_sep_endpoint_driver - Driver for a SEP coprocessor endpoint
 * @endpoint: Target endpoint ID (e.g. APPLE_SEP_EP_MESA = 0x04)
 * @name: Human-readable driver name (e.g. "apple-mesa")
 * @probe: Called when the endpoint is active and ready for communication
 * @remove: Called when the endpoint driver is unregistered or SEP is halted
 * @rx_callback: Callback receiving incoming mailbox packets for this endpoint
 * @driver_data: Private client driver pointer
 */
struct apple_sep_endpoint_driver {
	u8 endpoint;
	const char *name;
	int (*probe)(struct apple_sep_device *sdev);
	void (*remove)(struct apple_sep_device *sdev);
	void (*rx_callback)(struct apple_sep_device *sdev, struct apple_mbox_msg msg);
	void *driver_data;
	struct list_head node;
};

/**
 * apple_sep_register_driver - Register a client driver for a SEP endpoint
 * @drv: Endpoint driver specification
 *
 * Returns 0 on success, negative error code on failure.
 */
int apple_sep_register_driver(struct apple_sep_endpoint_driver *drv);

/**
 * apple_sep_unregister_driver - Unregister a client driver
 * @drv: Endpoint driver specification
 */
void apple_sep_unregister_driver(struct apple_sep_endpoint_driver *drv);

/**
 * apple_sep_send_msg - Send a message to the coprocessor on a client's endpoint
 * @sdev: SEP device handle passed during probe
 * @msg: Mailbox message structure (msg0 and msg1)
 *
 * Returns 0 on success, negative error code on failure.
 */
int apple_sep_send_msg(struct apple_sep_device *sdev, struct apple_mbox_msg msg);

/**
 * apple_sep_is_active - Check if sepOS is active in DRAM
 *
 * Returns true if sepOS runtime protocol is initialized.
 */
bool apple_sep_is_active(void);

#endif /* _APPLE_SEP_H */
