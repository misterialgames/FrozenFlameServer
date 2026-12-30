# RCON

RCON lets you administer your server from a client on your local network or VPN. It stays off until you set a password.

- Set a long, unique password with `-RconPassword="your-password"`. For Docker, set `RCON_PASSWORD` in `.env`. To connect from the Docker host, uncomment the localhost port mapping in the Compose file.
- Connect to the server on TCP port 25575 and enter `admin:your-password` as the RCON client password. Set `-RconPort` to use a different port.
- Use `-RconEnabled=False` to turn RCON off.

RCON traffic is unencrypted. Keep its port off the internet. Passwords passed on the command line can appear in the server log. Remove them before sharing a log.

- [Server commands](../RCON.commands)
- [Item IDs](https://github.com/misterialgames/FrozenFlameMods/blob/main/names/items.md)
