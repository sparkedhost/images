# ----------------------------------
# Sparked Host Custom Image
# Image: ghcr.io/sparkedhost/images:debian-${VERSION}
# ----------------------------------

ARG VERSION
FROM debian:${VERSION}-slim

LABEL author="DevOps Team at Sparked Host" maintainer="devops@sparkedhost.com"

RUN --mount=type=tmpfs,target=/var/lib/apt/lists \
    --mount=type=tmpfs,target=/var/cache/apt \
    export DEBIAN_FRONTEND=noninteractive \
    && dpkg --add-architecture i386 \
    && apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends \
        bash bzip2 ca-certificates curl dnsutils file fontconfig git gnupg iproute2 jq libatomic1 '^libicu[0-9]+$' \
        libstdc++6 libunwind8 net-tools netcat-openbsd openssl procps sqlite3 tar tini tzdata unzip wget xz-utils \
        zip \
        lib32gcc-s1 lib32stdc++6 lib32z1 libcurl3-gnutls:i386 libcurl4:i386 libncurses6:i386 \
        libssl3:i386 libtinfo6:i386 \
    && useradd -m -d /home/container -s /bin/bash container

# Install scripts need root. Wings sets the user for servers itself.
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh
CMD ["/bin/bash", "/entrypoint.sh"]
