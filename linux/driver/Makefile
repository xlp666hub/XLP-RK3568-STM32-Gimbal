obj-m += gimbal_mcu.o

SDK_DIR ?= /workspace/sdk
KDIR ?= $(SDK_DIR)/kernel-6.1
ARCH ?= arm64

# Auto-detect the Rockchip SDK ARM64 cross-compiler if not explicitly set
SDK_CC_PREFIX := $(firstword $(wildcard $(SDK_DIR)/prebuilts/gcc/linux-x86/aarch64/*/bin/aarch64-*-gnu-gcc))
ifneq ($(SDK_CC_PREFIX),)
CROSS_COMPILE ?= $(patsubst %gcc,%,$(SDK_CC_PREFIX))
else
CROSS_COMPILE ?= aarch64-linux-gnu-
endif

PWD := $(shell pwd)

.PHONY: all clean info

all:
	$(MAKE) -C $(KDIR) M=$(PWD) ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) modules

clean:
	$(MAKE) -C $(KDIR) M=$(PWD) ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) clean

info:
	@echo "KDIR          = $(KDIR)"
	@echo "ARCH          = $(ARCH)"
	@echo "CROSS_COMPILE = $(CROSS_COMPILE)"
