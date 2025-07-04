#!/bin/bash

STEAM_GAME_DIR="$HOME/.steam/steam/steamapps/common/Source SDK Base 2013 Multiplayer"

if [ ! -f "$STEAM_GAME_DIR/bin/linux64/vphysics.so.bk" ]; then
  mv "$STEAM_GAME_DIR/bin/linux64/vphysics.so" "$STEAM_GAME_DIR/bin/linux64/vphysics.so.bk"
fi

cp ./game/bin/linux64/vphysics.so "$STEAM_GAME_DIR/bin/linux64/vphysics.so"

export GAME_DEBUGGER="gdb"

./game/mod_hl2mp_linux64 -novid -console -windowed -w 1920 -h 1080 +sv_lan 1 +developer 1 +log on

