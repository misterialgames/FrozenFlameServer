FROM debian:trixie-slim

ARG HOST_UID=1000
ARG HOST_GID=1000

RUN if ! [ "$HOST_UID" -gt 0 ] 2>/dev/null || ! [ "$HOST_GID" -gt 0 ] 2>/dev/null; then \
        echo 'Set HOST_UID and HOST_GID to the IDs of a non-root Linux user.' >&2; exit 1; \
    fi \
    && apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl lib32gcc-s1 lib32stdc++6 \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --non-unique --gid "$HOST_GID" steam \
    && useradd --non-unique --uid "$HOST_UID" --gid steam --create-home --shell /bin/bash steam \
    && install -d -o steam -g steam /home/steam/steamcmd /var/lib/frozen-flame/install /var/lib/frozen-flame/world/Saved

USER steam
WORKDIR /home/steam

RUN curl -fSL --retry 3 https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz -o steamcmd.tar.gz \
    && tar -xzf steamcmd.tar.gz -C steamcmd \
    && rm steamcmd.tar.gz

COPY --chmod=755 start.sh /usr/local/bin/start-frozen-flame
ENTRYPOINT ["/usr/local/bin/start-frozen-flame"]
