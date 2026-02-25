#ifndef KERNEL_H
#define KERNEL_H

#include <stdint.h>

// Kernel functions
void _start();
void init_graphics();
void init_window_manager();
void init_memory();
void init_fs();
void init_network();
void init_syscalls();

#endif