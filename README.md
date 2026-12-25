# Frozen Flame Dedicated Server

The dedicated server supports the Heaven campaign. Use the same game version on the server and on every player's client.

## Set up a private world

Copy [Game.ini](./Game.ini) into `FrozenFlame\Saved\Config\WindowsServer` inside the dedicated server folder. Create the folder if needed. Edit these two settings before starting the server:

- `ServerPassword` sets the password players enter to join. An empty value allows players to join without a password.
- `MaxPlayers` limits how many players can join at once. The example uses 10.

The example disables PvP between players who are not friends. Restart the server after changing its settings.

Friends need an address they can reach. Use a local network or VPN, or forward the required ports on your router for friends connecting over the internet.

## Install on Windows

In Steam, select the `candidate` branch for **Frozen Flame - Dedicated Server** in the library. To install that branch with SteamCMD, run:

```powershell
.\steamcmd.exe +force_install_dir "C:\FrozenFlameServer" +login anonymous +app_update 1348640 -beta candidate validate +quit
```

## Start on Windows

Open PowerShell in the server folder and run:

```powershell
.\FrozenFlameServer.exe -log -MetaGameServerName="My Heaven Server" -Port=7777 -QueryPort=27015
```

`-log` opens the server console. `-MetaGameServerName` sets the name shown in the saved servers screen. `-Port` sets the game port. `-QueryPort` sets the Steam query port.

Add the server address in the game's saved servers screen. If the server and game are running on the same computer, use `127.0.0.1`.

## Install on Linux with SteamCMD

Install the 32-bit libraries required by SteamCMD for your distribution. Run these commands from a regular user account:

```sh
mkdir -p "$HOME/steamcmd"
cd "$HOME/steamcmd"
curl -fL https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz -o steamcmd_linux.tar.gz
tar -xzf steamcmd_linux.tar.gz
./steamcmd.sh +force_install_dir "$HOME/frozen-flame-server" +login anonymous +app_update 1348640 -beta candidate validate +quit
```

## Run with Docker

On an x86-64 Linux host with Docker Compose, open the [docker](./docker) folder and copy the settings file:

```sh
cp .env.example .env
```

Edit `.env` and set `SERVER_PASSWORD`. Use `STEAM_BRANCH=candidate` for the candidate branch, or leave it empty for the default branch. Then run:

```sh
docker compose up -d
```

Use `docker compose stop` to stop the server. To check for a Steam update, run `docker compose restart`. After editing `.env`, use `docker compose up -d` to apply the changes.

The `server-world` volume keeps your `Saved` folder separate from the Steam install. Updates stage a second copy of the server files. To back up your world, stop the server and copy the folder out:

```sh
docker compose stop
mkdir -p data
docker compose cp frozen-flame:/var/lib/frozen-flame/world/Saved ./data/
```

To use your own UTF-8 `Game.ini`, stop the server after the first run and copy the file to its config folder:

```sh
docker compose cp ./Game.ini frozen-flame:/var/lib/frozen-flame/world/Saved/Config/LinuxServer/Game.ini
docker compose up -d
```

The server takes its password and player limit from `.env`.

## Ports

| Port | Protocol | Used for |
| --- | --- | --- |
| 7777 | UDP | Game connections |
| 7777 | TCP | Status in the saved servers screen |
| 27015 | UDP | Steam queries |
| 25575 | TCP | RCON, when enabled |

## RCON

RCON stays off when no password is set. To enable it, start the server with `-RconPassword="your-password"` and use a long, unique password. Use `-RconEnabled=False` to turn RCON off. Use `-RconPort=25575` to set its port.

RCON traffic is unencrypted. Keep its port off the public internet and connect over a local network or VPN. Passwords given on the command line can appear in the server log. Remove them before sharing it.

Connect using the server address and RCON port. Enter the password as `admin:your-password` in your RCON client. See the [server command reference](./RCON.commands) and [item IDs](./ITEMS.md).

## Back up your world

Stop the server and copy `FrozenFlame\Saved\SaveGames` to a separate location. Back up this folder before updating the server or changing its settings.

## Local co-op

Use **World Settings** in the game to set up a local co-op world.
