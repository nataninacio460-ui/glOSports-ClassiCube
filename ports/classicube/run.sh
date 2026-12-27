#!/bin/sh
# ClassiCube launcher for goodluckOS
GAMEDIR=/home/player/ports/classicube
cd "$GAMEDIR" || exit 1
exec > "$GAMEDIR/log.txt" 2>&1

# Use the bundled OpenAL only when the system has none
if [ ! -e /usr/lib/libopenal.so.1 ] && [ ! -e /usr/lib/arm-linux-gnueabihf/libopenal.so.1 ]; then
  export LD_LIBRARY_PATH="$GAMEDIR/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
fi
export SDL_OPENGL_ES_DRIVER=1
chmod +x ./ClassiCube 2>/dev/null
exec ./ClassiCube "$@"
