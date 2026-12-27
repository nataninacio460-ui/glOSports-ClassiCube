#!/bin/bash
# Runs inside an ARMv7 Ubuntu 20.04 container
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends build-essential git ca-certificates \
  libsdl2-dev libgles2-mesa-dev libopenal1 zip file

git clone --depth 1 --branch 1.4.0 https://github.com/ClassiCube/ClassiCube.git /tmp/cc
cd /tmp/cc
ls src/posix third_party/bearssl

shopt -s nullglob
SRC=(src/*.c src/posix/*.c)
while IFS= read -r f; do SRC+=("$f"); done < <(find third_party/bearssl -name "*.c")
# Upstream blocks SDL builds on desktop Linux with an #error
grep -rl 'Some features are missing from the SDL' src | xargs -r sed -i '/#error.*Some features are missing from the SDL/d' || true

# SDL2 window (native gamepad support) + OpenGL ES 2 for Mali-400
gcc -O2 -fno-math-errno -march=armv7-a -mtune=cortex-a7 -mfpu=neon-vfpv4 -mfloat-abi=hard \
  -DCC_WIN_BACKEND=CC_WIN_BACKEND_SDL2 -DCC_GFX_BACKEND=CC_GFX_BACKEND_GL2 -DCC_BUILD_GLES \
  $(sdl2-config --cflags) "${SRC[@]}" "$ROOT/shim.c" -Wl,--wrap=SDL_GameControllerGetAxis -o ClassiCube -rdynamic -lpthread -lSDL2 -lGLESv2 -ldl -lm

# Report gamepad support (read from a file: "grep -q" on a pipe breaks under pipefail)
readelf --dyn-syms -W ClassiCube > /tmp/syms.txt
if grep -q SDL_GameController /tmp/syms.txt; then
  echo "Gamepad support: OK"
else
  echo "WARNING: no gamepad symbols found"
  grep -c GameController src/Window_SDL2.c || true
fi
readelf -d ClassiCube | grep NEEDED
if readelf -d ClassiCube | grep -qE 'libX11|libGL\.so'; then echo "ERROR: wrong backend linked"; exit 1; fi
strip ClassiCube
file ClassiCube | grep 'ELF 32-bit.*ARM'

# Package
VERSION=v0.9.0
OUT=/tmp/out
G=$OUT/ports/classicube
mkdir -p "$G/lib" "$G/licenses" "$OUT/.local/share/applications" "$OUT/.local/share/icons"
cp ClassiCube "$ROOT/ports/classicube/run.sh" "$ROOT/ports/classicube/options.txt" "$G/"
cp "$ROOT"/.local/share/applications/*.puppy "$OUT/.local/share/applications/"
cp "$ROOT/.local/share/icons/classicube.png" "$OUT/.local/share/icons/classicube.png"
cp "$ROOT/INSTALL.txt" "$OUT/"
cp license.txt "$G/licenses/ClassiCube.txt"
for l in libopenal.so.1 libsndio.so.7.0 libbsd.so.0; do
  cp -L "$(find /usr/lib/arm-linux-gnueabihf /lib/arm-linux-gnueabihf -name "$l" | head -1)" "$G/lib/"
done
for p in libopenal1 libsndio7.0 libbsd0; do
  cp "/usr/share/doc/$p/copyright" "$G/licenses/$p.txt"
done
cp /usr/share/common-licenses/LGPL-2 "$G/licenses/LGPL-2.txt"
dpkg-query -W libopenal1 libsndio7.0 libbsd0 libsdl2-dev gcc libc6 > "$G/licenses/package-versions.txt"
mkdir -p "$ROOT/dist"
cd "$OUT" && zip -r "$ROOT/dist/ClassiCube-glOS-ARMv7-$VERSION.zip" .
