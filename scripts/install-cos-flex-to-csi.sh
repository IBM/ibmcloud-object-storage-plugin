#!/bin/bash
HOST_UNAME="$(uname -s)"
case "$HOST_UNAME" in
  Linux)  HOST_OS="linux"  ;;
  Darwin) HOST_OS="darwin" ;;
  *)      echo "Unsupported OS: $HOST_UNAME"; exit 1 ;;
esac

HOST_MACHINE="$(uname -m)"
case "$HOST_MACHINE" in
  x86_64)          HOST_ARCH="amd64" ;;
  arm64|aarch64)   HOST_ARCH="arm64" ;;
  *)               echo "Unsupported architecture: $HOST_MACHINE"; exit 1 ;;
esac

GITHUB_REPO="IBM/ibmcloud-object-storage-plugin"
COS_FLEX_TO_CSI_ARCHIVE="$(curl -fsSL   "https://api.github.com/repos/${GITHUB_REPO}/releases/latest"   | grep -o "cos-flex-to-csi-v[^\"[:space:]]*-${HOST_OS}-${HOST_ARCH}\.tar\.gz"   | grep -v '\.sha256$'   | head -n 1)"

curl -fL -O "https://github.com/${GITHUB_REPO}/releases/latest/download/${COS_FLEX_TO_CSI_ARCHIVE}"
tar -xzf "$COS_FLEX_TO_CSI_ARCHIVE"
