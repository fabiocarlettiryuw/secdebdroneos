# Ambiente di build riproducibile: stesse versioni su laptop e su CI.
FROM debian:trixie
ENV DEBIAN_FRONTEND=noninteractive LC_ALL=C
RUN apt-get update && apt-get install -y --no-install-recommends \
      live-build debootstrap xorriso isolinux syslinux-common \
      squashfs-tools grub-pc-bin grub-efi-amd64-bin mtools dosfstools \
      ca-certificates curl wget git rsync procps file \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /build
