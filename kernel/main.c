/*
 * LightForge - experimental x86_64 operating system
 * Copyright (C) 2026 LightForge contributors
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU Affero General Public License as published
 * by the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 */

#include <stddef.h>
#include <stdint.h>

/*
 * Kernel entry point.
 *
 * This is only the first skeleton. Limine requests, framebuffer access,
 * and serial logging will be added in subsequent steps.
 */
__attribute__((noreturn))
void kmain(void)
{
    for (;;) {
        __asm__ volatile ("hlt");
    }
}
