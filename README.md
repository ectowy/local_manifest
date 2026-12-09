# Anshuman X Local Manifest

Custom Android ROM local manifest maintained by Anshuman X.

## Device Information

- Device: CMF Phone 1
- Codename: Tetris
- Maintainer: ectowyy

## Included Repositories

| Repository | Path |
|---|---|
| android_device_nothing_Tetris | device/nothing/Tetris |
| android_device_nothing_Tetris-kernel | device/nothing/Tetris-kernel |
| android_hardware_mediatek | hardware/mediatek |
| hardware_dolby | hardware/dolby |
| proprietary_vendor_nothing_Tetris | vendor/nothing/Tetris |
| vendor_bcr | vendor/bcr |
| android_device_mediatek_sepolicy_vndr | device/mediatek/sepolicy_vndr |
| vendor_lineage-priv_keys | vendor/lineage-priv/keys |

## Signing

ectowyy signing configuration.

Repository:
https://github.com/ectowy/vendor_lineage-priv_keys

Keep production private signing keys secure.

## Usage

mkdir -p .repo/local_manifests

curl -L https://raw.githubusercontent.com/ectowy/local_manifest/main/Tetris.xml \
-o .repo/local_manifests/Tetris.xml

repo sync -c

## Credits

- LineageOS
- Nothing Community
- MediaTek
- Original repository contributors
- Anshuman X

Maintained by ectowyy.
