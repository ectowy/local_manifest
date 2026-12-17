#!/usr/bin/env bash
# Direct setup: no local manifest clone is required.

set -Eeuo pipefail

ROOT="${PWD}"
NRG=0
SYNC=0
LINEAGE_BRANCH=""

usage() {
    echo "Usage: (run inside Android source root) $0 [--24.0|--23.2] [--nrg] [--sync]"
}

for arg in "$@"; do
    case "$arg" in
        --24.0) LINEAGE_BRANCH="lineage-24.0" ;;
        --23.2) LINEAGE_BRANCH="lineage-23.2" ;;
        --nrg) NRG=1 ;;
        --sync) SYNC=1 ;;
        --help|-h)
            usage
            exit 0
            ;;
        *)
            if [[ "$arg" != /* ]]; then
                arg="$PWD/$arg"
            fi
            ROOT="$arg"
            ;;
    esac
done

if [[ ! -d "$ROOT/.repo" ]]; then
    echo "ERROR: $ROOT is not a repo checkout (missing .repo/)" >&2
    exit 1
fi

if [[ -z "$LINEAGE_BRANCH" ]]; then
    echo "Which LineageOS branch do you want to use?"
    echo "  1) lineage-24.0"
    echo "  2) lineage-23.2"
    read -r -p "Select [1-2]: " choice

    case "$choice" in
        1) LINEAGE_BRANCH="lineage-24.0" ;;
        2) LINEAGE_BRANCH="lineage-23.2" ;;
        *)
            echo "ERROR: invalid selection" >&2
            exit 1
            ;;
    esac
fi

MANIFEST="Tetris.xml"
[[ "$NRG" == "1" ]] && MANIFEST="Tetris-nrg.xml"

MANIFEST_DIR="$ROOT/.repo/local_manifests"
mkdir -p "$MANIFEST_DIR"

RAW_URL="https://raw.githubusercontent.com/ectowy/local_manifest/$LINEAGE_BRANCH/$MANIFEST"
if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$RAW_URL" -o "$MANIFEST_DIR/$MANIFEST"
elif command -v wget >/dev/null 2>&1; then
    wget -qO "$MANIFEST_DIR/$MANIFEST" "$RAW_URL"
else
    echo "ERROR: curl or wget is required" >&2
    exit 1
fi

if [[ ! -s "$MANIFEST_DIR/$MANIFEST" ]]; then
    echo "ERROR: failed to download $MANIFEST for $LINEAGE_BRANCH" >&2
    exit 1
fi

find "$MANIFEST_DIR" -maxdepth 1 -type f -name 'Tetris*.xml' ! -name "$MANIFEST" -delete

if [[ "$SYNC" == "1" ]]; then
    (cd "$ROOT" && repo sync -c --force-sync --optimized-fetch --prune --no-clobber)
fi

echo "Installed $MANIFEST for $LINEAGE_BRANCH in $MANIFEST_DIR"
