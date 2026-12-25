# Install and update with SteamCMD

Use the same version of Frozen Flame on the server and on every player's game. Stop the server before updating. Use the same install command to update it.

## Windows

Download and extract [SteamCMD](https://developer.valvesoftware.com/wiki/SteamCMD#Windows). Open PowerShell in the SteamCMD folder and run:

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

## Server for the beta version

Players using the game's beta need the beta server. Add `-beta candidate` to the install or update command. Use separate install folders to keep both versions.

**Windows**

```powershell
.\steamcmd.exe +force_install_dir "C:\FrozenFlameServer-beta" +login anonymous +app_update 1348640 -beta candidate validate +quit
```

**Linux**

```sh
"$HOME/steamcmd/steamcmd.sh" +force_install_dir "$HOME/frozen-flame-server-beta" +login anonymous +app_update 1348640 -beta candidate validate +quit
```

Put [start-server.sh](../start-server.sh) in the Linux beta folder, set your name and password in it, then run:

```sh
cd "$HOME/frozen-flame-server-beta" && bash ./start-server.sh
```

[Back up your world](./SETTINGS.md#back-up-your-world) before switching versions. To return an installation to the normal version, run its command with `-beta public` in place of `-beta candidate`.
