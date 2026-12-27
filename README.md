# 🧱 glOSports-ClassiCube-v0.9.0

![Platform](https://img.shields.io/badge/device-GA36--MB-blue)
![OS](https://img.shields.io/badge/OS-goodluckOS-orange)
![Arch](https://img.shields.io/badge/arch-ARMv7%20armhf-green)
![Status](https://img.shields.io/badge/status-pre--release-yellow)

ClassiCube, rebuilt for the 32-bit GA36-MB handheld running goodluckOS.

## 📖 About

| Layer | What it is |
|---|---|
| Original game | Minecraft Classic by Mojang. **It is not included here.** |
| Engine | [ClassiCube](https://github.com/ClassiCube/ClassiCube), an independent open-source client written in C by UnknownShadow200 and contributors |
| Original port | An ARM64 (aarch64) handheld port by Damienne and TheWalkingTaco |
| This project | An ARMv7 adaptation: ClassiCube 1.4.0 recompiled from source and repackaged for goodluckOS |

This is not a renamed ARM64 port. The executable is compiled again for 32-bit ARM.

## ✨ Features

- Native ARMv7 hard-float executable
- OpenGL ES 2 rendering through SDL2 (no gl4es translation layer)
- Native gamepad input (no gptokeyb)
- goodluckOS menu entries, including a direct singleplayer shortcut
- Analog stick Y-axis correction for this console
- Faster default camera (`mousesensitivity=1000`)

## 🔧 Compatibility

| | |
|---|---|
| Console | GA36-MB (Allwinner A23/A33 family, Cortex-A7, Mali-400, 512 MB RAM) |
| OS | goodluckOS |
| Architecture / ABI | ARMv7-A, armhf (hard-float), NEON |
| C library | glibc 2.28 or newer |
| System libraries | SDL2, OpenGL ES 2 (`libGLESv2.so.2`) |
| Bundled fallback libraries | OpenAL Soft, sndio, libbsd |

| Item | Expected | Confirmed by build | Confirmed on GA36-MB |
|---|:-:|:-:|:-:|
| ARMv7 executable runs | ✅ | ✅ | ✅ |
| Direct singleplayer entry | ✅ | ✅ | ✅ |
| Analog camera control | ✅ | ✅ | ✅ |
| Y-axis correction | ✅ | ✅ | ⏳ |
| Audio | ✅ | — | ⏳ |
| Saving and loading maps | ✅ | — | ⏳ |
| Multiplayer | ❔ | — | ⏳ |
| Performance | ❔ | — | ⏳ |

## 📥 Installation

1. Open the [latest release](../../releases) and download `ClassiCube-glOS-ARMv7-v0.9.0.zip`.
2. Extract it.
3. Copy `ports` and `.local` to the root of the HOME partition (`/home/player` on the console). `.local` is hidden.
4. Add your own game assets (see below).
5. Restart the console and open **ClassiCube Singleplayer** in **Ports**.

```
/home/player/
├── ports/classicube/
│   ├── ClassiCube
│   ├── run.sh
│   ├── options.txt
│   ├── lib/
│   ├── licenses/
│   ├── texpacks/      <- you provide
│   └── audio/         <- you provide
└── .local/share/
    ├── applications/  classicube.puppy, classicube-singleplayer.puppy
    └── icons/         classicube.png
```

**Assets (not redistributed):** install ClassiCube from [classicube.net/download](https://www.classicube.net/download/) on another device, let it download its resources, then copy the `texpacks` and `audio` folders.

Upgrading: do not overwrite your `options.txt`.

## 🎮 Controls

| Console button | In-game action | Status |
|---|---|---|
| Left stick | Move | ✅ Confirmed (Y fix pending) |
| Right stick | Look | ✅ Confirmed (Y fix pending) |
| START + SELECT | Close the application (goodluckOS hotkey) | 📄 goodluckOS documentation |

Other buttons use ClassiCube's gamepad defaults and will be listed once verified on the console.

## 📸 Screenshots

No console screenshots yet.

## ⚠️ Known Issues

- The launcher's **Singleplayer** button does nothing. Use the **ClassiCube Singleplayer** menu entry.
- The inverted Y-axis fix has not been confirmed on hardware.
- Game assets must be copied manually.

## 🙏 Credits

### Game, engine and ports

| Name | Author | Use | License |
|---|---|---|---|
| Minecraft Classic | [Mojang](https://www.minecraft.net) | Game that ClassiCube is compatible with; not included | Proprietary |
| [ClassiCube](https://github.com/ClassiCube/ClassiCube) | UnknownShadow200 and contributors | Engine source (tag 1.4.0) | Modified BSD |
| ARM64 handheld port | Damienne, TheWalkingTaco | Starting point: structure and notes | See the original package |
| [goodluckOS](https://github.com/CodeZombie/goodluckOS) | CodeZombie and contributors | Target system | GPL-2.0 |
| ARMv7 adaptation | nataninacio460-ui | Build, testing on the console, publishing | See License |
| [Claude](https://claude.ai) | Anthropic | AI assistance: scripts, `shim.c`, documentation, icon | — |

### Libraries

| Name | Author | Use | License |
|---|---|---|---|
| [SDL2](https://libsdl.org) | Sam Lantinga and contributors | Window and input (system library) | zlib |
| [Mesa](https://mesa3d.org) | Mesa project | OpenGL ES headers and build library | MIT and others |
| [OpenAL Soft](https://openal-soft.org) | Chris Robinson and contributors | Audio (bundled) | LGPL-2.0-or-later |
| [sndio](https://sndio.org) | Alexandre Ratchov | OpenAL dependency (bundled) | ISC |
| [libbsd](https://libbsd.freedesktop.org) | libbsd project | sndio dependency (bundled) | BSD and others |
| [BearSSL](https://bearssl.org) | Thomas Pornin | TLS code compiled into the executable | MIT |
| [FreeType](https://freetype.org) | The FreeType Project | Font code compiled into the executable | FreeType License |
| [glibc](https://www.gnu.org/software/libc/) | GNU project | C library (system) | LGPL |

### Tools

| Name | Author | Use | License |
|---|---|---|---|
| [GCC](https://gcc.gnu.org) and binutils | GNU project | Compiler and binary checks | GPL |
| [Ubuntu 20.04](https://ubuntu.com) | Canonical and community | Build container and library packages | Various |
| [Docker](https://www.docker.com) | Docker, Inc. | Build container | Apache-2.0 (engine) |
| [QEMU](https://www.qemu.org) | QEMU project | ARM emulation during the build | GPL-2.0 |
| [GitHub Actions](https://github.com/features/actions) | GitHub | Build service | Service terms |
| [checkout](https://github.com/actions/checkout), [upload-artifact](https://github.com/actions/upload-artifact) | GitHub | Workflow steps | MIT |
| [setup-qemu-action](https://github.com/docker/setup-qemu-action) | Docker | Workflow step | Apache-2.0 |
| [Git](https://git-scm.com) | Git project | Source download | GPL-2.0 |
| [Info-ZIP](https://infozip.sourceforge.net) | Info-ZIP | Packaging | Info-ZIP |
| [Python](https://python.org) and [Pillow](https://python-pillow.org) | PSF; Jeffrey A. Clark and contributors | Icon generation | PSF; MIT-CMU |
| [DejaVu Fonts](https://dejavu-fonts.github.io) | DejaVu team | Lettering in the icon | DejaVu license |

The original ARM64 package also used [gl4es](https://github.com/ptitSeb/gl4es) and gptokeyb; neither is shipped here.

## 📜 Disclaimer

This is an unofficial technical adaptation of an existing port. It is not Minecraft and is not endorsed by Mojang, Microsoft, the ClassiCube developers, the original porters or the goodluckOS developers. All rights belong to their owners. No original game files are distributed. Use at your own risk.

## ⚖️ License

Each component keeps its own license; see `ports/classicube/licenses/` in the release ZIP.

- **ClassiCube binary:** redistributable with its copyright notices (included).
- **OpenAL Soft:** LGPL; the license is included, and the source is the `openal-soft` package of Ubuntu 20.04.
- **sndio, libbsd:** redistributable with their notices (included).
- **Game assets:** not redistributable here.
- **Scripts and `shim.c` of this repository:** license not chosen yet.

## 💬 Support

Open an [Issue](../../issues) with your console model, goodluckOS version, what you did, what happened, and `ports/classicube/log.txt`. Pull requests are welcome.
