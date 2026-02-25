CC = gcc
AS = nasm
LD = ld

CFLAGS = -ffreestanding -m64 -c -Iinclude
ASFLAGS = -f elf64
LDFLAGS = -T link.ld -nostdlib -m elf_x86_64

OBJ = kernel/kernel.o kernel/graphics.o kernel/window.o kernel/memory.o kernel/fs.o kernel/network.o kernel/syscalls.o apps/app_store_do.o apps/browser.o apps/calculator.o apps/terminal.o apps/settings.o

all: ibodoos1.1.iso

boot/boot.bin: boot/boot.asm
	$(AS) -f bin boot/boot.asm -o boot/boot.bin

boot/long_mode.bin: boot/long_mode.asm
	$(AS) -f bin boot/long_mode.asm -o boot/long_mode.bin

kernel/%.o: kernel/%.c
	$(CC) $(CFLAGS) $< -o $@

apps/%.o: apps/%.c
	$(CC) $(CFLAGS) $< -o $@

kernel.elf: $(OBJ)
	$(LD) $(LDFLAGS) $(OBJ) -o kernel.elf

ibodoos1.1.iso: boot/boot.bin kernel.elf
	mkdir -p iso/boot/grub
	cp kernel.elf iso/boot/
	cp boot/long_mode.bin iso/boot/
	echo 'menuentry "ibo do os" {' > iso/boot/grub/grub.cfg
	echo '  multiboot /boot/kernel.elf' >> iso/boot/grub/grub.cfg
	echo '  boot' >> iso/boot/grub/grub.cfg
	echo '}' >> iso/boot/grub/grub.cfg
	grub-mkrescue -o ibodoos1.1.iso iso/

clean:
	rm -rf *.o boot/*.o kernel/*.o apps/*.o kernel.elf ibodoos1.1.iso iso/