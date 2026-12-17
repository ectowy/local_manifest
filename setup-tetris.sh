#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$PWD"
MANIFEST="Tetris.xml"
SYNC=0

for arg in "$@"; do
    case "$arg" in
        --nrg) MANIFEST="Tetris-nrg.xml" ;;
        --sync) SYNC=1 ;;
        --help|-h)
            echo "Usage: $0 [ANDROID_SOURCE_ROOT] [--nrg] [--sync]"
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

clone_project() {
    local url="$1"
    local branch="$2"
    local path="$ROOT/$3"

    if [[ -d "$path/.git" ]]; then
        echo "SKIP: $path already exists"
        return
    fi

    mkdir -p "$(dirname "$path")"
    git clone --depth=1 --single-branch --branch "$branch" "$url" "$path"
}

mkdir -p "$ROOT/.repo/local_manifests"
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cp "$SCRIPT_DIR/$MANIFEST" "$ROOT/.repo/local_manifests/$MANIFEST"

clone_project "https://github.com/ectowy/android_device_nothing_Tetris.git" "lineage-23.2" "device/nothing/Tetris"
clone_project "https://github.com/lufrz/android_kernel_6.1_nothing_mt6878.git" "lineage-24.0-tetris" "kernel/platform/kernel-6.1/vendor/nothing/mt6878"
clone_project "https://github.com/lufrz/android_kernel_device_modules_6.1_nothing_mt6878.git" "lineage-24.0-tetris" "kernel/platform/kernel-6.1/vendor/nothing/mt6878-device-modules"
clone_project "https://github.com/lufrz/android_kernel_modules_nothing_mt6878.git" "lineage-24.0-tetris" "kernel/platform/kernel-6.1/vendor/nothing/mt6878-modules"
clone_project "https://github.com/zulhvoid/android_hardware_mediatek.git" "lunaA16" "hardware/mediatek"
clone_project "https://github.com/samakshkambxj/hardware_dolby.git" "16" "hardware/dolby"
clone_project "https://github.com/zulhvoid/proprietary_vendor_nothing_Tetris.git" "lunaA16" "vendor/nothing/Tetris"
clone_project "https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr.git" "lineage-23.2" "device/mediatek/sepolicy_vndr"

if [[ "$SYNC" == "1" ]]; then
    (cd "$ROOT" && repo sync -c --force-sync --optimized-fetch --prune --no-clobber)
fi

echo "Tetris lineage-23.2 projects and $MANIFEST are ready in $ROOT"
