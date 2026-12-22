#!/usr/bin/env bash
set -euo pipefail

KERNEL_VER="6.18.70"
TARBALL="linux-${KERNEL_VER}.tar.xz"
URL="https://cdn.kernel.org/pub/linux/kernel/v6.x/${TARBALL}"
WORK_DIR="../lkfl-work"

mkdir -p "${WORK_DIR}"
cd "${WORK_DIR}"

if [ ! -f "${TARBALL}" ]; then
  echo "Descargando ${TARBALL}..."
  curl -fLO "${URL}"
fi

echo "SHA-256 de ${TARBALL}:"
sha256sum "${TARBALL}"

if [ ! -d "linux-${KERNEL_VER}" ]; then
  echo "Extrayendo linux-${KERNEL_VER}..."
  tar -xf "${TARBALL}"
fi

echo "Listo en $(pwd)/linux-${KERNEL_VER}"
