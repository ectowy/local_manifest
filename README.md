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

## Automated setup

Run the setup script from this repository:

```bash
./setup-tetris.sh /path/to/lineage-source
```

The script asks for the LineageOS branch:

```text
1) lineage-24.0
2) lineage-23.2
```

It fetches the selected branch and copies only the matching `Tetris.xml` or `Tetris-nrg.xml` file into:

```text
/path/to/lineage-source/.repo/local_manifests/
```

The branch can also be selected without a prompt:

```bash
./setup-tetris.sh /path/to/lineage-source --24.0
./setup-tetris.sh /path/to/lineage-source --23.2
```

Use `--nrg` for `Tetris-nrg.xml`, and `--sync` to run `repo sync` after copying the manifest:

```bash
./setup-tetris.sh /path/to/lineage-source --24.0 --nrg --sync
./setup-tetris.sh /path/to/lineage-source --23.2 --sync
```

### Run directly from GitHub

You do not need to clone this repository. Run the script directly and pass the Android source checkout path:

```bash
curl -fsSL https://raw.githubusercontent.com/ectowy/local_manifest/lineage-24.0/setup-tetris.sh | bash -s -- /path/to/lineage-source --24.0
```

For `lineage-23.2`:

```bash
curl -fsSL https://raw.githubusercontent.com/ectowy/local_manifest/lineage-23.2/setup-tetris.sh | bash -s -- /path/to/lineage-source --23.2
```

To use the NRG manifest and synchronize afterward:

```bash
curl -fsSL https://raw.githubusercontent.com/ectowy/local_manifest/lineage-24.0/setup-tetris.sh | bash -s -- /path/to/lineage-source --24.0 --nrg --sync
```

## Credits

- LineageOS
- Nothing Community
- MediaTek
- Original repository contributors
- Anshuman X

Maintained by ectowyy.
