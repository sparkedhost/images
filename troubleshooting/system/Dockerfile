# ----------------------------------
# Sparked Host Custom Image
# Image: ghcr.io/sparkedhost/images:system
# ----------------------------------
FROM debian:trixie-slim

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      bash gawk sed grep coreutils procps iproute2 util-linux mount \
      wget ca-certificates gzip \
      mdadm smartmontools nvme-cli \
      lm-sensors pciutils sysstat iputils-ping netcat-openbsd \
 && rm -rf /var/lib/apt/lists/*

COPY ./system/entrypoint.sh /entrypoint.sh
CMD ["/bin/bash", "/entrypoint.sh"]
