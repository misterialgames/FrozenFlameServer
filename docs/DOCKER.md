# Run with Docker

On an x86-64 Linux host with Docker Compose, use a non-root account with Docker access. Download and extract this repository, then open the [docker](../docker) folder and run:

```sh
mkdir -p data
cp .env.example .env
printf '\nHOST_UID=%s\nHOST_GID=%s\n' "$(id -u)" "$(id -g)" >> .env
```

Edit `.env` and set `SERVER_NAME`. `SERVER_PASSWORD` is optional. The server allows 10 players unless you change `MAX_PLAYERS`. Leave `STEAM_BRANCH` empty for the normal version or use `experimental` for the experimental version.

```sh
docker compose up -d
```

Run `docker compose stop` to stop the server or `docker compose restart` to check for updates. Run `docker compose up -d` again after editing `.env`.

Use `docker compose logs` to see the full server log. Send commands with [RCON](./RCON.md#rcon).

The world and config live in `data`. Put your own `Game.ini` in `data/Config/LinuxServer`. [Back up your world](./SETTINGS.md#back-up-your-world) before updating or switching versions.
