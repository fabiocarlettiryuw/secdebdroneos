#!/usr/bin/env bash
# ============================================================
#  SecDebDroneOS - build della ISO
#    ./build.sh            build in container Docker
#    ./build.sh --native   build sull'host (richiede live-build + root)
#    ./build.sh --clean     pulisce gli artefatti
# ============================================================
set -euo pipefail
cd "$(dirname "$0")"
. ./config.env

MODE="docker"
case "${1:-}" in
  --native) MODE="native" ;;
  --clean)  MODE="clean"  ;;
  "")       ;;
  *) echo "Opzione sconosciuta: $1"; exit 2 ;;
esac

genera_branding() {
  echo ">> branding: ${DISTRO_NAME} ${DISTRO_VERSION}"
  mkdir -p config/includes.chroot/etc
  cat > config/includes.chroot/etc/os-release <<EOF
PRETTY_NAME="${DISTRO_NAME} ${DISTRO_VERSION} (${DISTRO_CODENAME})"
NAME="${DISTRO_NAME}"
VERSION_ID="${DISTRO_VERSION}"
VERSION="${DISTRO_VERSION} (${DISTRO_CODENAME})"
VERSION_CODENAME=${DISTRO_CODENAME}
ID=${DISTRO_SLUG}
ID_LIKE=debian
HOME_URL="${DISTRO_HOME}"
SUPPORT_URL="${DISTRO_HOME}/issues"
BUG_REPORT_URL="${DISTRO_HOME}/issues"
EOF
  cat > config/includes.chroot/etc/lsb-release <<EOF
DISTRIB_ID=${DISTRO_NAME}
DISTRIB_RELEASE=${DISTRO_VERSION}
DISTRIB_CODENAME=${DISTRO_CODENAME}
DISTRIB_DESCRIPTION="${DISTRO_NAME} ${DISTRO_VERSION} (basata su Debian ${DEBIAN_SUITE})"
EOF
  cat > config/includes.chroot/etc/motd <<EOF

  ${DISTRO_NAME} ${DISTRO_VERSION} "${DISTRO_CODENAME}"
  GNU/Linux per operazioni con droni - base Debian ${DEBIAN_SUITE}

  Verifica ambiente:  sddo-check
  Documentazione:     ${DISTRO_HOME}

EOF
  echo "${DISTRO_NAME} ${DISTRO_VERSION} \\n \\l" > config/includes.chroot/etc/issue
}

pulisci() {
  echo ">> pulizia artefatti (serve root: i file sono creati dal container)"
  sudo rm -rf .build cache chroot binary local build.log
  sudo rm -f config/binary config/bootstrap config/chroot config/common config/source
  sudo rm -f ./*.iso ./*.img ./*.packages ./*.contents ./*.files SHA256SUMS
  rm -f config/includes.chroot/etc/{os-release,lsb-release,motd,issue}
}

# Mette al sicuro le ISO esistenti prima di qualsiasi pulizia
ARCHIVIO_ISO="${ARCHIVIO_ISO:-$HOME/iso-release/archivio}"
for f in ./*.iso; do
  [ -e "$f" ] || continue
  mkdir -p "$ARCHIVIO_ISO"
  mv -n "$f" "$ARCHIVIO_ISO/$(date +%Y%m%d-%H%M%S)-$(basename "$f")"
done

[ "$MODE" = "clean" ] && { pulisci; exit 0; }

if [ "$MODE" = "native" ]; then
  [ "$(id -u)" -eq 0 ] || { echo "ERRORE: build nativo richiede root"; exit 1; }
  command -v lb >/dev/null || { echo "ERRORE: manca live-build"; exit 1; }
  genera_branding
  lb clean || true
  lb config
  lb build 2>&1 | tee build.log
else
  command -v docker >/dev/null || { echo "ERRORE: Docker assente"; exit 1; }
  genera_branding
  echo ">> immagine del builder"
  docker build -t "${DISTRO_SLUG}-builder" -f docker/Dockerfile.builder docker/
  echo ">> build della ISO nel container"
  docker run --rm --privileged \
    -v "$PWD":/build -w /build \
    -e HOST_UID="$(id -u)" -e HOST_GID="$(id -g)" \
    "${DISTRO_SLUG}-builder" \
    bash -c 'set -e
      lb clean || true
      lb config
      lb build 2>&1 | tee build.log
      chown -R "${HOST_UID}:${HOST_GID}" /build 2>/dev/null || true'
fi

echo
echo "=============================================="
ls -lh ./*.iso 2>/dev/null && sha256sum ./*.iso | tee SHA256SUMS
echo "=============================================="
