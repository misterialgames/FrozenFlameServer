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
2. Open [start-server.bat](./start-server.bat), press the download button, and put the file next to `FrozenFlameServer.exe`. Open the file in Notepad, set your name and password, then double-click it.
3. Open Frozen Flame, add `127.0.0.1` to your saved servers, and join it.

## Linux

1. [Set up SteamCMD](./docs/STEAMCMD.md#linux), then run:

   ```sh
   "$HOME/steamcmd/steamcmd.sh" +force_install_dir "$HOME/frozen-flame-server" +login anonymous +app_update 1348640 validate +quit
   ```
2. Open [start-server.sh](./start-server.sh), press the download button, and put the file in the server folder. Open it in a text editor to set your name and password, then run:

   ```sh
   cd "$HOME/frozen-flame-server" && bash ./start-server.sh
   ```
3. Open Frozen Flame, add your Linux server's address to your saved servers, and join it.

## Docker

Use Docker on an x86-64 Linux host with a non-root account that has Docker access.

Open the [docker](./docker) folder and run:

```sh
mkdir -p data
cp .env.example .env
printf '\nHOST_UID=%s\nHOST_GID=%s\n' "$(id -u)" "$(id -g)" >> .env
```

Edit `.env` and set `SERVER_NAME` and `SERVER_PASSWORD`. Then run:

```sh
docker compose up -d
```

See the [Docker guide](./docs/DOCKER.md) for updates and save locations.

## Invite friends

Have your friends add the server address and enter its password. Use your local address on the same network. For friends elsewhere, use a VPN or [forward the server ports](./docs/SETTINGS.md#ports).

## More

- [Settings and backups](./docs/SETTINGS.md)
- [SteamCMD installs, updates, and beta server](./docs/STEAMCMD.md)
- [RCON commands and item IDs](./docs/RCON.md)
