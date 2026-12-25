# Run with Docker

On an x86-64 Linux host, use a non-root account with Docker access. Open the [docker](../docker) folder and run:

```sh
mkdir -p data
cp .env.example .env
printf '\nHOST_UID=%s\nHOST_GID=%s\n' "$(id -u)" "$(id -g)" >> .env
```

Edit `.env` and set `SERVER_PASSWORD`. The server allows 10 players unless you change `MAX_PLAYERS`. Leave `STEAM_BRANCH` empty for the normal version or use `candidate` for the beta.

```sh
docker compose up -d
```

Run `docker compose stop` to stop the server or `docker compose restart` to check for updates. Run `docker compose up -d` again after editing `.env`.

The world and config live in `data`. Put your own `Game.ini` in `data/Config/LinuxServer`. [Back up your world](./SETTINGS.md#back-up-your-world) before updating or switching versions.
