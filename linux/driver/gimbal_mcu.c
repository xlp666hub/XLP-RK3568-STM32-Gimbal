// SPDX-License-Identifier: GPL-2.0
/*
 * RK3568 + STM32 Two-Axis Gimbal MCU Driver
 * Stage 2.1: Minimal loadable kernel module skeleton
 */

#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt

#include <linux/init.h>
#include <linux/kernel.h>
#include <linux/module.h>

static int __init gimbal_mcu_init(void)
{
	pr_info("module loaded (skeleton v0.1)\n");
	return 0;
}

static void __exit gimbal_mcu_exit(void)
{
	pr_info("module unloaded\n");
}

module_init(gimbal_mcu_init);
module_exit(gimbal_mcu_exit);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("xlp");
MODULE_DESCRIPTION("RK3568 + STM32 Two-Axis Gimbal MCU Driver");
MODULE_VERSION("0.1");
