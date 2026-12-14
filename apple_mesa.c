// SPDX-License-Identifier: GPL-2.0-only
/*
 * Apple Silicon Mesa (Touch ID) Biometric Sensor Driver
 *
 * Copyright (C) 2026 Antigravity Authors
 */

#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt

#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/init.h>
#include <linux/fs.h>
#include <linux/miscdevice.h>
#include <linux/uaccess.h>
#include <linux/wait.h>
#include <linux/completion.h>
#include <linux/slab.h>

#include "apple_sep.h"

#define APPLE_MESA_VERSION "0.1.0"

/* Verbosity Level: 0=clean production, 1=verbose protocol tracing */
static int debug = 1;
module_param(debug, int, 0644);
MODULE_PARM_DESC(debug, "Verbosity level: 0=clean production, 1=verbose protocol tracing");

#define mesa_dbg(fmt, ...) \
	do { \
		if (unlikely(debug >= 1)) \
			pr_info("[DEBUG] " fmt, ##__VA_ARGS__); \
	} while (0)

/* Mesa Opcodes & Payloads (Endpoint 0x04) */
#define MESA_OP_SBIO_INIT         0x73
#define MESA_PAYLOAD_SBIO_INIT    0x00000007
#define MESA_OP_FINGER_STATUS     0x75
#define MESA_OP_CAPTURE_IMAGE     0x76

enum apple_mesa_state {
	MESA_STATE_UNINITIALIZED = 0,
	MESA_STATE_WAITING_SEP_BUS,
	MESA_STATE_SBIO_SENT,
	MESA_STATE_READY,
	MESA_STATE_TIMEOUT,
	MESA_STATE_ERROR,
};

struct apple_mesa_device {
	struct apple_sep_device *sdev;
	struct miscdevice miscdev;
	struct completion cmd_ack;

	/* Hardware State Machine */
	enum apple_mesa_state state;
	u8 last_tx_opcode;
	u8 last_rx_opcode;
	u8 last_rx_status;
	u32 last_rx_payload;
	int last_error;
	char status_str[256];
	bool registered;
};

static struct apple_mesa_device *g_mesa;

static void mesa_update_status(struct apple_mesa_device *mesa, int err)
{
	const char *bus_str = (mesa->sdev && apple_sep_is_active()) ? "SEP_ACTIVE" :
			      (mesa->sdev) ? "SEP_WAIT_ACTIVE" : "SEP_DISCONNECTED";
	const char *state_str;
	char err_str[32];

	mesa->last_error = err;

	switch (mesa->state) {
	case MESA_STATE_READY:           state_str = "READY"; break;
	case MESA_STATE_SBIO_SENT:       state_str = "AWAITING_0x73_ACK"; break;
	case MESA_STATE_WAITING_SEP_BUS: state_str = "WAITING_SEP_BUS"; break;
	case MESA_STATE_TIMEOUT:         state_str = "TIMEOUT_0x73"; break;
	case MESA_STATE_ERROR:           state_str = "ERROR"; break;
	default:                         state_str = "UNINITIALIZED"; break;
	}

	if (err == 0) {
		snprintf(err_str, sizeof(err_str), "0:NONE");
	} else if (err == -ETIMEDOUT) {
		snprintf(err_str, sizeof(err_str), "ETIMEDOUT:NO_SBIO_ACK");
	} else if (err == -ENODEV) {
		snprintf(err_str, sizeof(err_str), "ENODEV:BUS_OFFLINE");
	} else {
		snprintf(err_str, sizeof(err_str), "%d:EIO", err);
	}

	scnprintf(mesa->status_str, sizeof(mesa->status_str),
		  "MESA-STATUS: [VER:%s] [BUS:%s] [EP:0x04] [STATE:%s] [LAST_TX:0x%02x] [LAST_ACK:0x%02x] [ERR:%s]",
		  APPLE_MESA_VERSION, bus_str, state_str, mesa->last_tx_opcode, mesa->last_rx_status, err_str);

	pr_info("%s\n", mesa->status_str);
}

static void apple_mesa_rx_callback(struct apple_sep_device *sdev, struct apple_mbox_msg msg)
{
	u8 ep = msg.msg0 & 0xFF;
	u8 tag = (msg.msg0 >> 8) & 0xFF;
	u8 opcode = (msg.msg0 >> 16) & 0xFF;
	u8 status = (msg.msg0 >> 24) & 0xFF;
	u32 payload = (u32)(msg.msg0 >> 32);

	mesa_dbg("Mesa RX: EP=0x%02x Tag=0x%02x Opcode=0x%02x Status=0x%02x Payload=0x%08x\n",
		 ep, tag, opcode, status, payload);

	if (!g_mesa)
		return;

	g_mesa->last_rx_opcode = opcode;
	g_mesa->last_rx_status = status;
	g_mesa->last_rx_payload = payload;

	if (opcode == MESA_OP_SBIO_INIT) {
		if (status == 0) {
			g_mesa->state = MESA_STATE_READY;
			mesa_update_status(g_mesa, 0);
		} else {
			g_mesa->state = MESA_STATE_ERROR;
			mesa_update_status(g_mesa, -EIO);
		}
	}

	complete(&g_mesa->cmd_ack);
}

static int apple_mesa_send_cmd(struct apple_mesa_device *mesa, u8 opcode, u8 tag, u8 param, u32 payload)
{
	struct apple_mbox_msg msg;

	mesa->last_tx_opcode = opcode;

	msg.msg0 = (((u64)payload) << 32) |
		   (((u64)param)   << 24) |
		   (((u64)opcode)  << 16) |
		   (((u64)tag)     << 8)  |
		   APPLE_SEP_EP_MESA;
	msg.msg1 = 0;

	mesa_dbg("Mesa TX: Opcode=0x%02x Tag=0x%02x Param=0x%02x Payload=0x%08x [Msg0:0x%016llx]\n",
		 opcode, tag, param, payload, msg.msg0);

	reinit_completion(&mesa->cmd_ack);
	return apple_sep_send_msg(mesa->sdev, msg);
}

static ssize_t apple_mesa_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
{
	char kbuf[512];
	int len;

	if (!g_mesa)
		return -ENODEV;

	len = scnprintf(kbuf, sizeof(kbuf),
			"%s\n"
			"Hardware: Apple Silicon Mesa Biometric Sensor\n"
			"Endpoint: 0x04 ('mesa')\n"
			"State: %s\n"
			"Last RX Status: 0x%02x\n"
			"Last RX Payload: 0x%08x\n"
			"Last Error: %d\n",
			g_mesa->status_str,
			(g_mesa->state == MESA_STATE_READY) ? "READY" :
			(g_mesa->state == MESA_STATE_SBIO_SENT) ? "AWAITING_0x73_ACK" :
			(g_mesa->state == MESA_STATE_WAITING_SEP_BUS) ? "WAITING_SEP_BUS" :
			(g_mesa->state == MESA_STATE_TIMEOUT) ? "TIMEOUT_0x73" : "UNINITIALIZED",
			g_mesa->last_rx_status,
			g_mesa->last_rx_payload,
			g_mesa->last_error);

	return simple_read_from_buffer(buf, count, ppos, kbuf, len);
}

static ssize_t apple_mesa_write(struct file *file, const char __user *buf, size_t count, loff_t *ppos)
{
	char kbuf[64];
	u32 opcode = 0, tag = 1, param = 0, payload = 0;

	if (count >= sizeof(kbuf))
		return -EINVAL;
	if (copy_from_user(kbuf, buf, count))
		return -EFAULT;
	kbuf[count] = '\0';

	if (sscanf(kbuf, "%x %x %x %x", &opcode, &tag, &param, &payload) < 1)
		return -EINVAL;

	if (!g_mesa || !g_mesa->sdev)
		return -ENODEV;

	apple_mesa_send_cmd(g_mesa, (u8)opcode, (u8)tag, (u8)param, payload);
	return count;
}

static const struct file_operations apple_mesa_fops = {
	.owner   = THIS_MODULE,
	.read    = apple_mesa_read,
	.write   = apple_mesa_write,
};

static int apple_mesa_probe(struct apple_sep_device *sdev)
{
	unsigned long timeout;
	int ret;

	if (!g_mesa)
		return -ENOMEM;

	if (g_mesa->sdev && g_mesa->state == MESA_STATE_READY) {
		mesa_dbg("Apple Mesa biometric driver already initialized and ready\n");
		return 0;
	}

	g_mesa->sdev = sdev;
	init_completion(&g_mesa->cmd_ack);

	/* Register /dev/apple-mesa misc device only once */
	if (!g_mesa->registered) {
		g_mesa->miscdev.minor = MISC_DYNAMIC_MINOR;
		g_mesa->miscdev.name = "apple-mesa";
		g_mesa->miscdev.fops = &apple_mesa_fops;

		ret = misc_register(&g_mesa->miscdev);
		if (ret) {
			pr_err("Failed to register /dev/apple-mesa device: %d\n", ret);
			g_mesa->state = MESA_STATE_ERROR;
			mesa_update_status(g_mesa, ret);
			return ret;
		}
		g_mesa->registered = true;
	}

	/* If SEP is not yet active, enter WAITING state */
	if (!apple_sep_is_active()) {
		g_mesa->state = MESA_STATE_WAITING_SEP_BUS;
		mesa_update_status(g_mesa, 0);
		return 0;
	}

	/* Dispatch SBIO Initialization (0x73) */
	g_mesa->state = MESA_STATE_SBIO_SENT;
	mesa_update_status(g_mesa, 0);

	ret = apple_mesa_send_cmd(g_mesa, MESA_OP_SBIO_INIT, 1, 0, MESA_PAYLOAD_SBIO_INIT);
	if (ret) {
		g_mesa->state = MESA_STATE_ERROR;
		mesa_update_status(g_mesa, ret);
		return ret;
	}

	/* Wait up to 500ms for firmware ACK */
	timeout = wait_for_completion_timeout(&g_mesa->cmd_ack, msecs_to_jiffies(500));
	if (timeout == 0) {
		g_mesa->state = MESA_STATE_TIMEOUT;
		mesa_update_status(g_mesa, -ETIMEDOUT);
	}

	return 0;
}

static void apple_mesa_remove(struct apple_sep_device *sdev)
{
	if (g_mesa && g_mesa->registered) {
		misc_deregister(&g_mesa->miscdev);
		g_mesa->registered = false;
	}
	if (g_mesa) {
		g_mesa->sdev = NULL;
		g_mesa->state = MESA_STATE_UNINITIALIZED;
	}
	pr_info("Apple Mesa biometric driver removed\n");
}

static struct apple_sep_endpoint_driver apple_mesa_endpoint_driver = {
	.endpoint    = APPLE_SEP_EP_MESA,
	.name        = "apple-mesa",
	.probe       = apple_mesa_probe,
	.remove      = apple_mesa_remove,
	.rx_callback = apple_mesa_rx_callback,
};

static int __init apple_mesa_init(void)
{
	int ret;

	g_mesa = kzalloc(sizeof(*g_mesa), GFP_KERNEL);
	if (!g_mesa)
		return -ENOMEM;

	ret = apple_sep_register_driver(&apple_mesa_endpoint_driver);
	if (ret) {
		kfree(g_mesa);
		g_mesa = NULL;
		return ret;
	}

	mesa_update_status(g_mesa, 0);
	pr_info("Apple Mesa biometric driver v%s initialized\n", APPLE_MESA_VERSION);
	return 0;
}

static void __exit apple_mesa_exit(void)
{
	apple_sep_unregister_driver(&apple_mesa_endpoint_driver);
	kfree(g_mesa);
	g_mesa = NULL;
	pr_info("Apple Mesa biometric driver module unloaded\n");
}

module_init(apple_mesa_init);
module_exit(apple_mesa_exit);

MODULE_AUTHOR("Antigravity Authors");
MODULE_DESCRIPTION("Apple Silicon Mesa Biometric (Touch ID) Sensor Driver");
MODULE_VERSION(APPLE_MESA_VERSION);
MODULE_LICENSE("GPL v2");
