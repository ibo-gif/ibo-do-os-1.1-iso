#ifndef GRAPHICS_H
#define GRAPHICS_H

#include <stdint.h>

// Framebuffer info
#define FB_WIDTH 1024
#define FB_HEIGHT 768
#define FB_BPP 32

extern uint32_t* framebuffer;

// Graphics functions
void put_pixel(int x, int y, uint32_t color);
void draw_rect(int x, int y, int w, int h, uint32_t color);
void clear_screen(uint32_t color);

#endif