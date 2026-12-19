# LightForge

LightForge is an experimental x86_64 operating system written in C.

## Design direction

LightForge is an independent operating system inspired by Linux's architecture and design principles. The project may incorporate compatible code from existing projects, including Linux, while preserving the original copyright notices and license terms for reused components.

## Current goals

- Boot on x86_64 using the Limine bootloader.
- Start with a minimal C kernel entry point.
- Print text to the screen.
- Develop and test in VirtualBox.

## Build

The GitHub Actions workflow performs a freestanding cross-compilation check.
The bootable image and Limine integration will be added in a later step.

## License

The original LightForge project code is licensed under the GNU General Public License v2.0 only (SPDX identifier: GPL-2.0-only).
See [LICENSE](LICENSE).

Third-party components may be distributed under their own licenses. Their copyright notices, license texts, and applicable conditions must be retained. Before incorporating or redistributing third-party code, check the license and any file-specific exceptions.
