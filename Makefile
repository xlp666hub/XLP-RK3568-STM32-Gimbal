CONTAINER ?= rk3568-dev
BOARD_USER ?= cat
BOARD_IP ?= 192.168.50.2
IMAGE ?= rk3568-dev:22.04

.PHONY: help driver deploy ssh dev-build dev-up dev-sh

help:
	@echo "常用命令:"
	@echo "    make driver       -在容器里编译gimbal_mcu.ko"
	@echo "    make deploy       -先编译再scp传到板子/tmp/"
	@echo "    make ssh          -ssh登陆板子"
	@echo "    make dev-build    -根据docker/Dockerfile编译docker镜像"
	@echo "    make dev-up       -删除原来的容器并根据docker镜像重新创建"
	@echo "    make dev-sh       -启动容器并进入容器"

driver:
	docker exec $(CONTAINER) make -C /workspace/linux/driver all

deploy: driver
	scp linux/driver/gimbal_mcu.ko $(BOARD_USER)@$(BOARD_IP):/tmp/

ssh:
	ssh $(BOARD_USER)@$(BOARD_IP)

dev-build:
	docker build -f docker/Dockerfile -t $(IMAGE) .

dev-up:
	-docker rm -f $(CONTAINER)
	docker run -dit --name $(CONTAINER) --privileged -v $(CURDIR):/workspace $(IMAGE) bash

dev-sh:
	docker start $(CONTAINER)
	docker exec -it $(CONTAINER) bash
