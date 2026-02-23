#!/usr/bin/env bash
set -euo pipefail

# Installs the NCGSI Beamer theme into a TeX tree.
# Default target: $HOME/texmf (personal TeX tree for TeX Live).
#
# Usage:
#   ./scripts/install.sh
#   ./scripts/install.sh --prefix ~/texmf
#   ./scripts/install.sh --with-assets
#   ./scripts/install.sh --prefix ~/.local/share/texmf --with-assets

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

PREFIX="${HOME}/texmf"
WITH_ASSETS=0

print_help() {
  cat <<'EOF'
Install NCGSI Beamer theme into a TeX tree.

Options:
  --prefix PATH       Install prefix (default: ~/texmf)
  --with-assets       Also install ./common/* into TEXMF tree
  -h, --help          Show this help

What it installs:
  - beamerthemencgsi.sty -> <prefix>/tex/latex/ncgsi/
  - (optional) common/*  -> <prefix>/tex/latex/ncgsi/common/

After install, use in your .tex:
  \usetheme{ncgsi}

If you installed assets with --with-assets, reference them explicitly:
  \ncgsisetup{logo=ncgsi/common/logo.png, background=ncgsi/common/background.png}
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --prefix)
      [[ $# -ge 2 ]] || { echo "ERROR: --prefix requires a PATH" >&2; exit 2; }
      PREFIX="$2"
      shift 2
      ;;
    --with-assets)
      WITH_ASSETS=1
      shift
      ;;
    -h|--help)
      print_help
      exit 0
      ;;
    *)
      echo "ERROR: unknown argument: $1" >&2
      echo "Run with --help for usage." >&2
      exit 2
      ;;
  esac
done

THEME_SRC="${ROOT_DIR}/beamerthemencgsi.sty"
if [[ ! -f "${THEME_SRC}" ]]; then
  echo "ERROR: not found: ${THEME_SRC}" >&2
  exit 1
fi

TEXDIR="${PREFIX}/tex/latex/ncgsi"
mkdir -p "${TEXDIR}"

cp -f "${THEME_SRC}" "${TEXDIR}/beamerthemencgsi.sty"

echo "Installed theme to: ${TEXDIR}/beamerthemencgsi.sty"

if [[ "${WITH_ASSETS}" -eq 1 ]]; then
  ASSET_SRC="${ROOT_DIR}/common"
  ASSET_DST="${TEXDIR}/common"
  if [[ -d "${ASSET_SRC}" ]]; then
    mkdir -p "${ASSET_DST}"
    # Copy only regular files from common/ (keep it simple and predictable)
    cp -f "${ASSET_SRC}"/* "${ASSET_DST}/" 2>/dev/null || true
    echo "Installed assets to: ${ASSET_DST}/"
  else
    echo "WARN: ${ASSET_SRC} not found; skipping assets." >&2
  fi
fi

# Refresh filename database where relevant
if command -v texhash >/dev/null 2>&1; then
  texhash "${PREFIX}" >/dev/null 2>&1 || texhash >/dev/null 2>&1 || true
  echo "Refreshed TeX filename database (texhash)."
elif command -v mktexlsr >/dev/null 2>&1; then
  mktexlsr "${PREFIX}" >/dev/null 2>&1 || mktexlsr >/dev/null 2>&1 || true
  echo "Refreshed TeX filename database (mktexlsr)."
else
  echo "NOTE: texhash/mktexlsr not found; TeX may still find files in ~/texmf without it." >&2
fi

echo "Done."
