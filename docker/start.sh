#!/usr/bin/env bash
set -euo pipefail
umask 077

install_dir=/var/lib/frozen-flame/install
world_dir=/var/lib/frozen-flame/world
saved_config="$world_dir/Saved/Config/LinuxServer"
server_exe=FrozenFlame/Binaries/Linux/FrozenFlameServer-Linux-Shipping
steamcmd="$HOME/steamcmd/steamcmd.sh"
runtime_config=/tmp/frozen-flame-config

server_name="${SERVER_NAME:-My Heaven Server}"
server_password="${SERVER_PASSWORD:-}"
max_players="${MAX_PLAYERS:-10}"
game_port="${GAME_PORT:-7777}"
query_port="${QUERY_PORT:-27015}"
rcon_port="${RCON_PORT:-25575}"
rcon_password="${RCON_PASSWORD:-}"
steam_branch="${STEAM_BRANCH:-public}"

for port in "$game_port" "$query_port" "$rcon_port"; do
    if [[ ! $port =~ ^[1-9][0-9]{0,4}$ ]] || (( port > 65535 )); then
        echo 'Ports must be numbers from 1 to 65535.' >&2
        exit 1
    fi
done

if [[ ! $max_players =~ ^[1-9][0-9]{0,9}$ ]] || (( max_players > 2147483647 )); then
    echo 'MAX_PLAYERS must be a positive whole number.' >&2
    exit 1
fi

if [[ $server_password == *'?'* || $server_password == *'#'* ]]; then
    echo 'SERVER_PASSWORD cannot contain ? or # because the game uses them in join addresses.' >&2
    exit 1
fi

if [[ ! $steam_branch =~ ^[A-Za-z0-9_][A-Za-z0-9_.-]*$ ]]; then
    echo 'STEAM_BRANCH must be a Steam branch name.' >&2
    exit 1
fi

# An interrupted update leaves the active install in place.
current_slot=$(readlink "$install_dir/current" || true)
case "$current_slot" in
    slot-a) update_slot=slot-b ;;
    slot-b) update_slot=slot-a ;;
    '') update_slot=slot-a ;;
    *) echo 'The active server install is invalid.' >&2; exit 1 ;;
esac

stop_update() {
    kill -TERM -- "-$update_pid" 2>/dev/null || true
    wait "$update_pid" 2>/dev/null || true
    exit 0
}

update_server() {
    local update_dir="$install_dir/$update_slot"
    local update_pid update_status=0

    rm -rf -- "$update_dir" && mkdir -p "$update_dir" || return 1
    if [[ -n $current_slot && -x $install_dir/$current_slot/$server_exe ]]; then
        cp -a --reflink=auto "$install_dir/$current_slot/." "$update_dir/" || return 1
    fi

    echo 'Checking for a server update on Steam.'
    setsid "$steamcmd" +@ShutdownOnFailedCommand 1 +@NoPromptForPassword 1 \
        +force_install_dir "$update_dir" +login anonymous \
        +app_update 1348640 -beta "$steam_branch" +quit &
    update_pid=$!
    trap stop_update INT TERM
    wait "$update_pid" || update_status=$?
    trap - INT TERM

    (( update_status == 0 )) && [[ -f $update_dir/$server_exe ]] || return 1
    chmod u+x "$update_dir/$server_exe" || return 1
    ln -sfn "$update_slot" "$install_dir/next" || return 1
    mv -Tf "$install_dir/next" "$install_dir/current" || return 1
    current_slot="$update_slot"
}

if ! update_server; then
    if [[ -n $current_slot && -x $install_dir/$current_slot/$server_exe ]]; then
        echo 'Steam update failed. Starting the previously installed server.' >&2
    else
        echo 'Steam update failed and no server is installed.' >&2
        exit 1
    fi
fi

copy_config() {
    local file=$1
    local source="$saved_config/$file"
    if [[ ! -f $source ]]; then
        return
    fi

    # Copy player settings while reserving the keys set by .env.
    LC_ALL=C awk -v file="$file" '
        NR == 1 { sub(/^\357\273\277/, "") }
        {
            line = $0
            sub(/^[[:space:]]+/, "", line)
            sub(/[[:space:]]+$/, "", line)
            if (line ~ /^\[.*\]$/) section = tolower(line)
            if (line ~ /^[~+.!@^*-]?[[:alnum:]_]+[[:space:]]*=/) {
                key = tolower(line)
                sub(/=.*/, "", key)
                sub(/^[~+.!@^*-]/, "", key)
                sub(/[[:space:]]+$/, "", key)
                if (file == "Game.ini" &&
                    section == "[/script/frozenflame.fgamesession]" && key == "serverpassword") next
                if (file == "Engine.ini" && section == "[url]" &&
                    (key == "metagameservername" || key == "rconpassword" || key == "rconenabled")) next
            }
            print
        }' "$source"
}

ini_string() {
    local value=$1
    value="${value//\\/\\\\}"
    value="${value//\"/\\\"}"
    value="${value//$'\r'/\\r}"
    value="${value//$'\n'/\\n}"
    value="${value//$'\t'/\\t}"
    printf '"%s"' "$value"
}

mkdir -p "$saved_config" "$runtime_config"
{
    copy_config Game.ini
    printf '\n[/Script/FrozenFlame.FGameSession]\nServerPassword='
    ini_string "$server_password"
    printf '\n'
} > "$runtime_config/Game.ini"

{
    copy_config Engine.ini
    printf '\n[URL]\nMetaGameServerName='
    ini_string "$server_name"
    printf '\nRconPassword='
    ini_string "$rcon_password"
    if [[ -n $rcon_password ]]; then
        printf '\nRconEnabled=True\n'
    else
        printf '\nRconEnabled=False\n'
    fi
} > "$runtime_config/Engine.ini"

server="$install_dir/$current_slot/$server_exe"
cd "$(dirname "$server")"

if [[ -f steamclient.so ]]; then
    mkdir -p "$HOME/.steam/sdk64"
    ln -sfn "$PWD/steamclient.so" "$HOME/.steam/sdk64/steamclient.so"
fi

echo 'Starting the Frozen Flame server.'
exec "$server" "?MaxPlayers=$max_players" -unattended -stdout -FullStdOutLogOutput \
    "-UserDir=$world_dir" "-GameIni=$runtime_config/Game.ini" "-EngineIni=$runtime_config/Engine.ini" \
    "-Port=$game_port" "-QueryPort=$query_port" "-RconPort=$rcon_port"
