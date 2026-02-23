#!/usr/bin/env bash
set -euo pipefail

# Uninstalls the NCGSI Beamer theme from a TeX tree.
# Usage:
#   ./scripts/uninstall.sh
#   ./scripts/uninstall.sh --prefix ~/texmf

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

PREFIX="${HOME}/texmf"

print_help() {
  cat <<'EOF'
Uninstall NCGSI Beamer theme from a TeX tree.

Options:
  --prefix PATH   TeX tree prefix (default: ~/texmf)
  -h, --help      Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --prefix)
      [[ $# -ge 2 ]] || { echo "ERROR: --prefix requires a PATH" >&2; exit 2; }
      PREFIX="$2"
      shift 2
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

TEXDIR="${PREFIX}/tex/latex/ncgsi"

rm -f "${TEXDIR}/beamerthemencgsi.sty"

# Remove assets dir if empty-ish; don't be destructive
if [[ -d "${TEXDIR}/common" ]]; then
  rmdir "${TEXDIR}/common" 2>/dev/null || true
fi

# Remove theme dir if empty
if [[ -d "${TEXDIR}" ]]; then
  rmdir "${TEXDIR}" 2>/dev/null || true
fi

# Refresh filename database where relevant
if command -v texhash >/dev/null 2>&1; then
  texhash "${PREFIX}" >/dev/null 2>&1 || texhash >/dev/null 2>&1 || true
elif command -v mktexlsr >/dev/null 2>&1; then
  mktexlsr "${PREFIX}" >/dev/null 2>&1 || mktexlsr >/dev/null 2>&1 || true
fi

echo "Uninstalled NCGSI theme from prefix: ${PREFIX}"
