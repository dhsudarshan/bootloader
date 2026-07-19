ASM=nasm
BUILD_DIR=build/
SRC_DIR=src/

$(BUILD_DIR)/floppy_img.img:$(BUILD_DIR)/boot.bin
	cp $(BUILD_DIR)/boot.bin $(BUILD_DIR)/floppy_img.img
	truncate -s 1440k $(BUILD_DIR)/floppy_img.img

$(BUILD_DIR)/boot.bin:$(SRC_DIR)/bootloader.asm
	$(ASM) -f bin $(SRC_DIR)/bootloader.asm -o $(BUILD_DIR)/boot.bin

debug:
	qemu -s -S -fda floppy_img.img 
	gdb	
	