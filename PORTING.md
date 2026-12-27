# ARM64 port vs. ARMv7 adaptation

| | Original ARM64 port | This adaptation |
|---|---|---|
| Architecture | aarch64 | ARMv7-A armhf |
| Engine | ClassiCube (reports 1.3.6) | ClassiCube 1.4.0 |
| Graphics | OpenGL through gl4es | OpenGL ES 2 |
| Input | gptokeyb and SDL2 | SDL2 gamepad |
| Stick Y-axis | unchanged | inverted by `shim.c` (`--wrap`) |
| Launcher | `ClassiCube.sh` (PortMaster) | `run.sh` and puppy entries |
| Icon | original cover | new AI-made artwork |

## Build

Run the **Build ClassiCube ARMv7** workflow. `build.sh` runs in an emulated armhf Ubuntu 20.04 container with `-march=armv7-a -mtune=cortex-a7 -mfpu=neon-vfpv4 -mfloat-abi=hard`.
