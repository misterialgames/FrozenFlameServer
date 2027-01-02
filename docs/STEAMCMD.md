# Install and update with SteamCMD

Use the same version of Frozen Flame on the server and on every player's game. Stop the server before updating. Use the same install command to update it.

## Windows

Download and extract [SteamCMD](https://steamcdn-a.akamaihd.net/client/installer/steamcmd.zip). Open PowerShell in the SteamCMD folder and run:

```powershell
.\steamcmd.exe +force_install_dir "C:\FrozenFlameServer" +login anonymous +app_update 1348640 validate +quit
```

## Linux

Install your distribution's 32-bit libraries for SteamCMD. On Debian or Ubuntu, run `sudo apt install lib32gcc-s1 lib32stdc++6 curl`. Then download SteamCMD as your regular user:

```sh
mkdir -p "$HOME/steamcmd"
cd "$HOME/steamcmd"
curl -fL https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz -o steamcmd_linux.tar.gz
tar -xzf steamcmd_linux.tar.gz
```

Install or update the normal server:

```sh
"$HOME/steamcmd/steamcmd.sh" +force_install_dir "$HOME/frozen-flame-server" +login anonymous +app_update 1348640 validate +quit
```

To keep it running after logout, install and open `tmux` before running the [Linux start command](../README.md#linux). Press **Ctrl+B**, then **D**, to leave it running. Run `tmux attach` to return to it.

## Server for the experimental version

Players using the experimental game version need the experimental server. Add `-beta experimental` to the install or update command. Use separate install folders to keep both versions.

**Windows**

```powershell
.\steamcmd.exe +force_install_dir "C:\FrozenFlameServer-beta" +login anonymous +app_update 1348640 -beta experimental validate +quit
```

**Linux**

```sh
"$HOME/steamcmd/steamcmd.sh" +force_install_dir "$HOME/frozen-flame-server-beta" +login anonymous +app_update 1348640 -beta experimental validate +quit
```

Open [start-server.sh](../start-server.sh), press the download button, and put it in the Linux experimental server folder. Open it in a text editor and set your server name in it. Then run:

```sh
cd "$HOME/frozen-flame-server-beta" && bash ./start-server.sh
```

[Back up your world](./SETTINGS.md#back-up-your-world) before switching versions. To return an installation to the normal version, run its command with `-beta public` in place of `-beta experimental`.

If you already run a `candidate` server, run the SteamCMD update with `-beta experimental` in the same install folder and leave your saves and `Game.ini` where they are.
