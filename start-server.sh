#!/usr/bin/env bash
set -eu
SERVER_NAME='My Frozen Flame Server'
SERVER_PASSWORD=''
MAX_PLAYERS=10
# Leave double quotes out of the name, and double quotes, ? and # out of the password.

cd -- "$(dirname -- "$0")"
args=("?MaxPlayers=$MAX_PLAYERS" -log "-MetaGameServerName=\"$SERVER_NAME\"" "-ServerPassword=\"$SERVER_PASSWORD\"")
if [[ -f FrozenFlameServer.sh ]]; then
    exec bash ./FrozenFlameServer.sh "${args[@]}"
fi

if [[ ! -f FrozenFlame/Binaries/Linux/FrozenFlameServer-Linux-Shipping ]]; then
    echo 'Put this file in the Frozen Flame server folder.' >&2
    exit 1
fi
cd FrozenFlame/Binaries/Linux
exec ./FrozenFlameServer-Linux-Shipping "${args[@]}"
