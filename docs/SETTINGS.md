# Server settings

Start the server once, then stop it. Copy [Game.ini](../Game.ini) to the config folder for your setup. Create the folder if needed.

| System | Config folder |
| --- | --- |
| Windows | `FrozenFlame/Saved/Config/WindowsServer` inside the server folder |
| Linux | `FrozenFlame/Saved/Config/LinuxServer` inside the server folder |
| Docker | `data/Config/LinuxServer` inside the [docker](../docker) folder |

Edit the file and restart the server. Remove the leading semicolon from a gameplay setting to change it.

| Setting | In Game.ini | Launch argument |
| --- | --- | --- |
| Server name shown in saved servers | | `-MetaGameServerName="My Server"` |
| Optional password players enter to join | `ServerPassword` | `-ServerPassword="your-password"` |
| Maximum players, set to 10 in the example | `MaxPlayers` | `"?MaxPlayers=10"` |
| Game port and saved server status | | `-Port=7777` |
| Steam query port | | `-QueryPort=27015` |
| Server log | | `-log` |

Add launch arguments after the executable or start script. For example, run this in PowerShell from the Windows server folder:

```powershell
.\FrozenFlameServer.exe -log -MetaGameServerName="My Server"
```

The start files set the name, password, and player limit. A nonempty join password in `Game.ini` takes priority over the password in the start file or Docker `.env`. The player limit in the start file or Docker `.env` takes priority over `Game.ini`.

## Ports

Friends on your local network or VPN use the server's address on that network. If they connect over the internet, forward the game, status and Steam query ports to the server on your router and allow them through the server firewall.

| Port | Protocol | Used for |
| --- | --- | --- |
| 7777 | UDP | Game connections |
| 7777 | TCP | Status in saved servers |
| 27015 | UDP | Steam queries |
| 25575 | TCP | [RCON](./RCON.md), for administration on a private network |

## Back up your world

Stop the server before backing up, updating, or switching versions. Copy the save folder to a separate location.

| Setup | Save folder |
| --- | --- |
| Windows | `FrozenFlame\Saved\SaveGames` inside the server folder |
| Linux | `FrozenFlame/Saved/SaveGames` inside the server folder |
| Docker | `data/SaveGames` next to the Compose file |

Back up the entire `Saved` folder, or `data` for Docker, to keep your settings too.
