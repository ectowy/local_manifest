# Ectowyy Local Manifest

Custom Android ROM local manifest maintained by Ectowyy.

## Device Information

- Device: CMF Phone 1
- Codename: Tetris
- Maintainer: ectowyy

## Included Repositories

| Repository | Path |
|---|---|
| android_device_nothing_Tetris | device/nothing/Tetris |
| android_kernel_6.1_nothing_mt6878 | kernel/platform/kernel-6.1/vendor/nothing/mt6878 |
| android_kernel_device_modules_6.1_nothing_mt6878 | kernel/platform/kernel-6.1/vendor/nothing/mt6878-device-modules |
| android_kernel_modules_nothing_mt6878 | kernel/platform/kernel-6.1/vendor/nothing/mt6878-modules |
| android_hardware_mediatek | hardware/mediatek |
| hardware_dolby | hardware/dolby |
| proprietary_vendor_nothing_Tetris | vendor/nothing/Tetris |
| vendor_bcr | vendor/bcr |
| android_device_mediatek_sepolicy_vndr | device/mediatek/sepolicy_vndr |
| vendor_lineage-priv_keys | vendor/lineage-priv |

## Signing

ectowyy signing configuration.

Repository:
https://github.com/ectowy/vendor_lineage-priv_keys

Keep production private signing keys secure.

## Usage

Inside a prepared LineageOS source checkout:

```bash
mkdir -p .repo/local_manifests
cp Tetris.xml .repo/local_manifests/Tetris.xml
repo sync -c --force-sync --optimized-fetch --prune --no-clobber
```

For the NRG variant:

```bash
cp Tetris-nrg.xml .repo/local_manifests/Tetris-nrg.xml
repo sync -c --force-sync --optimized-fetch --prune --no-clobber
```

Do not enable both manifest variants in the same checkout unless they are intentionally intended to describe identical project overlays. This `lineage-23.2` branch targets LineageOS 23.2, inline Linux 6.1 kernel sources, and the matching Tetris device, vendor and MediaTek repositories.

## Run directly from GitHub

You do not need to clone this repository. Run the following commands from the Android source checkout directory.

For `lineage-24.0`:

```bash
curl -fsSL https://raw.githubusercontent.com/ectowy/local_manifest/2a5d456/setup-tetris.sh | bash -s -- --24.0
```

For `lineage-23.2`:

```bash
curl -fsSL https://raw.githubusercontent.com/ectowy/local_manifest/6c3f0ad/setup-tetris.sh | bash -s -- --23.2
```

For `lineage-23.2` with the NRG manifest:

```bash
curl -fsSL https://raw.githubusercontent.com/ectowy/local_manifest/6c3f0ad/setup-tetris.sh | bash -s -- --23.2 --nrg
```

To use the NRG manifest and synchronize afterward:

```bash
curl -fsSL https://raw.githubusercontent.com/ectowy/local_manifest/2a5d456/setup-tetris.sh | bash -s -- --24.0 --nrg --sync
```

## Credits

- LineageOS
- Nothing Community
- MediaTek
- Original repository contributors
- Anshuman X

Maintained by ectowyy.
