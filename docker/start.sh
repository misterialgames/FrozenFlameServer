#!/usr/bin/env bash
set -eu

install_dir=/var/lib/frozen-flame/install
server="$install_dir/FrozenFlame/Binaries/Linux/FrozenFlameServer-Linux-Shipping"
steamcmd="$HOME/steamcmd/steamcmd.sh"
name="${SERVER_NAME:-My Frozen Flame Server}"
password="${SERVER_PASSWORD:-}"
rcon_password="${RCON_PASSWORD:-}"
max_players="${MAX_PLAYERS:-10}"
branch="${STEAM_BRANCH:-public}"

if [[ ! $max_players =~ ^[1-9][0-9]{0,9}$ ]] || (( max_players > 2147483647 )); then
    echo 'MAX_PLAYERS must be a positive whole number.' >&2
    exit 1
fi
if [[ $name$rcon_password$password == *\"* || $password == *\?* || $password == *\#* ]]; then
    echo 'Leave double quotes out of names and passwords, and ? and # out of the join password.' >&2
    exit 1
fi
if [[ ! $branch =~ ^[A-Za-z0-9_][A-Za-z0-9_.-]*$ ]]; then
    echo 'STEAM_BRANCH must be a Steam branch name.' >&2
    exit 1
fi

if ! "$steamcmd" +@ShutdownOnFailedCommand 1 +@NoPromptForPassword 1 \
    +force_install_dir "$install_dir" +login anonymous +app_update 1348640 -beta "$branch" +quit; then
    echo 'Steam update failed. Trying the installed server.' >&2
fi
if [[ ! -f $server ]]; then
    echo 'No server is installed.' >&2
    exit 1
fi

chmod u+x "$server"
cd "$(dirname "$server")"
if [[ -f steamclient.so ]]; then
    mkdir -p "$HOME/.steam/sdk64"
    ln -sfn "$PWD/steamclient.so" "$HOME/.steam/sdk64/steamclient.so"
fi

rcon_enabled=False
[[ -z $rcon_password ]] || rcon_enabled=True
exec "$server" "?MaxPlayers=$max_players" -unattended -stdout -FullStdOutLogOutput \
    -UserDir=/var/lib/frozen-flame/world "-MetaGameServerName=\"$name\"" "-ServerPassword=\"$password\"" \
    "-Port=${GAME_PORT:-7777}" "-QueryPort=${QUERY_PORT:-27015}" "-RconPort=${RCON_PORT:-25575}" \
    "-RconEnabled=$rcon_enabled" "-RconPassword=\"$rcon_password\""
