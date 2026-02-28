IMAGE ?= codex-chroot
HOST_UID := $(shell id -u)

.PHONY: build run bash version

build:
	docker build \
		--build-arg HOST_UID=$(HOST_UID) \
		-t $(IMAGE) .

run:
	./codex-chroot

bash:
	./codex-chroot --bash

version:
	./codex-chroot --version
