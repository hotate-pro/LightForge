CC := clang
LD := ld.lld

CFLAGS := --target=x86_64-unknown-none-elf \
          -std=c11 -ffreestanding -fno-stack-protector \
          -fno-pic -fno-pie -mno-red-zone -mcmodel=kernel \
          -Wall -Wextra -Werror -O2

LDFLAGS := -nostdlib -static -T linker.ld

BUILD_DIR := build
KERNEL_OBJ := $(BUILD_DIR)/main.o
KERNEL_ELF := $(BUILD_DIR)/kernel.elf

.PHONY: all clean

all: $(KERNEL_ELF)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(KERNEL_OBJ): kernel/main.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(KERNEL_ELF): $(KERNEL_OBJ) linker.ld
	$(LD) $(LDFLAGS) $(KERNEL_OBJ) -o $@

clean:
	rm -rf $(BUILD_DIR)
