#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="${PWD}"
NRG=0
SYNC=0
LINEAGE_BRANCH=""

usage() {
    echo "Usage: $0 [ANDROID_SOURCE_ROOT] [--24.0|--23.2] [--nrg] [--sync]"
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

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
MANIFEST="Tetris.xml"
[[ "$NRG" == "1" ]] && MANIFEST="Tetris-nrg.xml"

MANIFEST_DIR="$ROOT/.repo/local_manifests"
mkdir -p "$MANIFEST_DIR"

if [[ -d "$SCRIPT_DIR/.git" ]]; then
    git -C "$SCRIPT_DIR" fetch origin "$LINEAGE_BRANCH"
fi

if git -C "$SCRIPT_DIR" cat-file -e "origin/$LINEAGE_BRANCH:$MANIFEST" 2>/dev/null; then
    git -C "$SCRIPT_DIR" show "origin/$LINEAGE_BRANCH:$MANIFEST" > "$MANIFEST_DIR/$MANIFEST"
elif git -C "$SCRIPT_DIR" cat-file -e "HEAD:$MANIFEST" 2>/dev/null && \
     [[ "$(git -C "$SCRIPT_DIR" branch --show-current)" == "$LINEAGE_BRANCH" ]]; then
    git -C "$SCRIPT_DIR" show "HEAD:$MANIFEST" > "$MANIFEST_DIR/$MANIFEST"
else
    echo "ERROR: $MANIFEST not found on $LINEAGE_BRANCH" >&2
    exit 1
fi

find "$MANIFEST_DIR" -maxdepth 1 -type f -name 'Tetris*.xml' ! -name "$MANIFEST" -delete

if [[ "$SYNC" == "1" ]]; then
    (cd "$ROOT" && repo sync -c --force-sync --optimized-fetch --prune --no-clobber)
fi

echo "Installed $MANIFEST for $LINEAGE_BRANCH in $MANIFEST_DIR"
