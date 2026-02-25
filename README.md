ibo do os 1.1

Это 64-битная операционная система "ibo do os" с новым приложением "app store do".

## Структура проекта
ibo_do_os_1.1/
├── boot/
│   ├── boot.asm          # 16-битный загрузчик
│   └── long_mode.asm     # Переход в 64-битный long mode
├── kernel/
│   ├── kernel.c          # Ядро на C (64-bit)
│   ├── graphics.c        # Графическая подсистема
│   ├── window.c          # Оконный менеджер
│   ├── memory.c          # Управление памятью
│   ├── fs.c              # Файловая система
│   ├── network.c         # Сетевой стек
│   └── syscalls.c        # Системные вызовы
├── apps/
│   ├── app_store_do.c    # Новое приложение "app store do" - рисует зеленый прямоугольник
│   ├── browser.c         # Браузер (stub)
│   ├── calculator.c      # Калькулятор (stub)
│   ├── terminal.c        # Терминал (stub)
│   └── settings.c        # Настройки (stub)
├── include/
│   ├── kernel.h
│   ├── graphics.h
│   └── apps.h
├── link.ld               # Линкер скрипт
├── Makefile              # Скрипт сборки
└── README.md

## Сборка и запуск

1. Установите необходимые инструменты: gcc, nasm, ld, grub-mkrescue (из grub-pc-bin), xorriso.
2. Запустите `make` для сборки ISO (ibodoos1.1.iso).

### Запуск в QEMU
`qemu-system-x86_64 -cdrom ibodoos1.1.iso`

### Запуск в VirtualBox
1. Создайте новую виртуальную машину: File > New.
2. Выберите тип: Other/Unknown (64-bit).
3. Выделите память (например, 512 MB).
4. Создайте виртуальный диск (VHD или VDI).
5. В настройках VM: Storage > Controller: IDE > Add Optical Drive > Choose ibodoos1.1.iso.
6. Запустите VM.

### Запуск в VMware
1. Создайте новую виртуальную машину: File > New Virtual Machine.
2. Выберите "I will install the operating system later".
3. Выберите тип: Other > Other (64-bit).
4. Выделите память и диск.
5. В настройках VM: CD/DVD > Use ISO image file > Выберите ibodoos1.1.iso.
6. Запустите VM.

OS загрузится и запустит приложение "app store do", которое рисует зелёный прямоугольник на экране.