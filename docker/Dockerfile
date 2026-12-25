FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl lib32gcc-s1 lib32stdc++6 util-linux \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --shell /bin/bash steam \
    && install -d -o steam -g steam /home/steam/steamcmd /var/lib/frozen-flame/install /var/lib/frozen-flame/world

USER steam
WORKDIR /home/steam

RUN curl -fSL --retry 3 https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz -o steamcmd.tar.gz \
    && tar -xzf steamcmd.tar.gz -C steamcmd \
    && rm steamcmd.tar.gz

COPY --chmod=755 start.sh /usr/local/bin/start-frozen-flame
ENTRYPOINT ["/usr/local/bin/start-frozen-flame"]
