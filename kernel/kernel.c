#include "kernel.h"
#include "graphics.h"
#include "apps.h"

#include "kernel.h"
#include "graphics.h"
#include "apps.h"

void _start() {
    init_graphics();
    init_window_manager();
    init_memory();
    init_fs();
    init_network();
    init_syscalls();

    // Clear screen
    clear_screen(0x000000);

    // Run app store do as default
    run_app_store_do();

    // Infinite loop
    while (1) {}
}

void init_graphics() {
    // Assume framebuffer at 0xFD000000 or something, but for simplicity, stub
    framebuffer = (uint32_t*)0xFD000000;
}

void init_window_manager() {
    // Stub
}

void init_memory() {
    // Stub
}

void init_fs() {
    // Stub
}

void init_network() {
    // Stub
}

void init_syscalls() {
    // Stub
}