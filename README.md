# Frozen Flame Dedicated Server

Host your own [Frozen Flame](https://store.steampowered.com/app/715400/Frozen_Flame/) world and play co-op with friends. The world stays online even when you are not playing, so anyone in your group can join at any time. By default there is room for 10 players.

## System requirements

| | Minimum, 1 to 4 players | Recommended, up to 10 players |
| --- | --- | --- |
| CPU | 2 cores | 4 cores, 3 GHz or faster |
| RAM | 10 GB | 16 GB |
| Disk | 10 GB SSD | 20 GB SSD |

The server uses about 7 GB of RAM as soon as the world loads, so 8 GB is too tight. A fast core matters more than having many cores. On Linux, use a 64-bit system such as Debian 12.

These are early estimates and may change.

## Windows

1. In your Steam Library, show **Tools** and install **Frozen Flame - Dedicated Server**. Right-click it and select **Manage > Browse local files**.
2. Open [start-server.bat](./start-server.bat), press the download button, and put the file next to `FrozenFlameServer.exe`. Open the file in Notepad and set your server name. A password is optional. Then double-click the file.
3. Open Frozen Flame, add `127.0.0.1` to your saved servers, and join it.

## Linux

1. [Set up SteamCMD](./docs/STEAMCMD.md#linux), then run:

   ```sh
   "$HOME/steamcmd/steamcmd.sh" +force_install_dir "$HOME/frozen-flame-server" +login anonymous +app_update 1348640 validate +quit
   ```
2. Open [start-server.sh](./start-server.sh), press the download button, and put the file in the server folder. Open it in a text editor and set your server name. A password is optional. Then run:

   ```sh
   cd "$HOME/frozen-flame-server" && bash ./start-server.sh
   ```
3. Open Frozen Flame, add your Linux server's address to your saved servers, and join it.

## Docker

Use Docker Compose on an x86-64 Linux host with a non-root account that has Docker access.

Download and extract this repository, then open the [docker](./docker) folder and run:

```sh
mkdir -p data
cp .env.example .env
printf '\nHOST_UID=%s\nHOST_GID=%s\n' "$(id -u)" "$(id -g)" >> .env
```

Edit `.env` and set `SERVER_NAME`. `SERVER_PASSWORD` is optional. Then run:

```sh
docker compose up -d
```

See the [Docker guide](./docs/DOCKER.md) for updates and save locations.

## Play with friends

Give your friends the server address. They add it to their saved servers in the game and join. If you set a password, they need that too.

| Where your friends are | Address to give them |
| --- | --- |
| Same home network | The local address of the server computer, for example `192.168.1.10` |
| Anywhere else | Your public IP address, after you [open the server ports](./docs/SETTINGS.md#ports) on your router |
| Same VPN as you | The VPN address of the server computer |

## Change the game rules

[Game.ini](./Game.ini) holds the rules of your world: player and monster damage, monster health, leveling speed, day length, PvP, what drops on death, harvest yields, building costs, and support. Each setting has a short explanation in the file.

1. Start the server once, then stop it.
2. Copy [Game.ini](./Game.ini) to the config folder. Create the folder if needed.
   - Windows: `FrozenFlame\Saved\Config\WindowsServer` inside the server folder
   - Linux: `FrozenFlame/Saved/Config/LinuxServer` inside the server folder
   - Docker: `data/Config/LinuxServer` inside the [docker](./docker) folder
3. Remove the semicolon in front of a setting, change its value, and start the server again.

For example, this doubles monster health:

```ini
MonstersHealthMultiplier=2.0
```

## Manage your server

Use the [server console or RCON](./docs/RCON.md) to kick or ban players, save the world, send messages, or give items while the server is running.

- [All commands](./RCON.commands)
- [Item IDs](https://github.com/misterialgames/FrozenFlameMods/blob/main/names/items.md) for giving items to players

## More guides

- [Settings, ports, and backups](./docs/SETTINGS.md)
- [Updates and the experimental server](./docs/STEAMCMD.md)
- [Docker](./docs/DOCKER.md)

See the [Frozen Flame mods guide](https://github.com/misterialgames/FrozenFlameMods) for installing mods on a dedicated server.
