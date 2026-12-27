# ----------------------------------
# Sparked Host Custom Image
# Image: ghcr.io/sparkedhost/images:alpine-${VERSION}
# ----------------------------------

ARG VERSION
FROM alpine:${VERSION}

LABEL author="DevOps Team at Sparked Host" maintainer="devops@sparkedhost.com"

RUN apk upgrade --no-cache \
    && apk add --no-cache \
        bash bind-tools bzip2 ca-certificates curl file fontconfig gcompat git gnupg icu-libs iproute2 jq libatomic libstdc++ \
        net-tools netcat-openbsd openssl procps sqlite tar tini tzdata unzip wget xz zip \
    && adduser -D -h /home/container -s /bin/bash container

# Install scripts need root. Wings sets the user for servers itself.
ENV USER=container HOME=/home/container

WORKDIR /home/container

COPY ./entrypoint.sh /entrypoint.sh
CMD ["/bin/bash", "/entrypoint.sh"]
