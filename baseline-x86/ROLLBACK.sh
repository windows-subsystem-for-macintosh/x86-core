#!/bin/sh
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
target=${1:?provide a modified project copy}
test -d "$target"
cd "$target"
echo "988d93f49151213912b499a7c4202a3051a8a785cba7c2cf27d1be558753b7c5  WSM-Adreno.cmd" | sha256sum -c -
echo "d827f651de16308a21094fb1b1440b31b6c572ad0b98ba923342e09900f25194  WSM-Finder.cmd" | sha256sum -c -
echo "bfce892ffeb2a7503e40981a75382bfc6967df850ad05dceba6cef09b7ddde88  WSM-MateBook-120.cmd" | sha256sum -c -
echo "cf51ffad04bcb2cc5b3192bfbba0b0e5065fd21b338f7a11df8d72866a96d8e0  WSM-MetalD3D-Fast.cmd" | sha256sum -c -
echo "454d07ec9fa3d8757fdc7e47e44f9c70b6a019016c593b2b008592cf273a68dd  WSM-MetalD3D-Window.cmd" | sha256sum -c -
echo "c8ec6b0e770086d3ba2a0fe31036ef27b01fee53f43ac140bbbece8404842137  WSM-MetalD3D.cmd" | sha256sum -c -
echo "d6f4c1a7f977f5e1014608e92793a5b487c33882fd8c7e28feea4b3f16fbf726  gpu-ops/g3/v26/desktopctl.py" | sha256sum -c -
echo "a60a496c52908f6447b3c8fffeb88db2883b59b70f428f3bf07b067aa9064c7c  gpu-ops/g3/v26/launch_wsl.py" | sha256sum -c -
echo "7122302a67de017c541e151c851e72d3fb2965641f33fc0b5cfce3be7bbd05f2  gpu-ops/g3/v26/render.py" | sha256sum -c -
echo "5419ef4bfcc032d971ffc946c10381bca8bb979f5bf21eea2574a3be95422465  gpu-ops/g3/v26/runner.py" | sha256sum -c -
echo "28373af7b410a40e659bd42adc80e2aef5bba65c872747c5f31fdcb9eb4c481b  gpu-ops/g3/v26/shadow.py" | sha256sum -c -
echo "99701852c0f4825baf7ee19a7365c8ed2525ba0fac621eb6e43b3f4e919924ae  gpu-ops/g3/v26/stage.py" | sha256sum -c -
echo "e0b2fb59f7fcf683b3353ceb8bb4c94f436d1661ccc7b0e0ec3bb1eecaacdf5d  gpu-ops/g3/v26/live_worker.py" | sha256sum -c -
echo "87817c786e7b83abae2fa3345974a85576d71eca7a976ff13f7d3036bbd8b5c2  wsl-native/install.py" | sha256sum -c -
echo "96b4e3a2bb6beb31308ea3325e315a73b64aba39ed9c1f6c738a573e6ffd6b5f  wsl-native/migrate.sh" | sha256sum -c -
echo "0101fa3f9da5d64b0035eab9d354dc097554bf1bb3f40302aff3414e89c04f5d  wsl-native/README.md" | sha256sum -c -
echo "e63d56ac26b4c9f0ea9d34e6e4f63ca869ba9bbe11a161162ad9de86f6e67900  gpu-ops/g3/v26/wsm_network.py" | sha256sum -c -
echo "57895dabc3ae29c4e298a34aa38e57fd8d44161dac24624f38ffa89d443ee0cb  gpu-ops/g3/v26/dev.wsm.network.plist" | sha256sum -c -
echo "a7936c146730507169998a95f11baa05238f68db22de7524fbb7fa4262c5453f  wsl-native/retire.py" | sha256sum -c -
echo "0a8fe91e0e9577b01f218679c81378fbda52286d8a05d15ef0bd19ce51b7b41d  wsl-native/test_baseline.py" | sha256sum -c -
echo "86beeb26c19bb8ccb595d0c3fa6a0b49a9a78189fca266d589896f82da2f600d  WSM-Local.cmd" | sha256sum -c -
echo "672191eba1eb1e38c8d694af27d2343fc4b24c8d9ac5151161acb4dce95410e3  wsl-native/local/README.md" | sha256sum -c -
echo "2614982d1ae02ad9459f3758f7a19444e099cf82f11960b3b9ce464979a898e6  wsl-native/local/abi.c" | sha256sum -c -
echo "6eea182a5e721396e6fa9c88e4f5ecfab7e06bb39c20ab4e2e8f9699dc9dfa7d  wsl-native/local/audit.py" | sha256sum -c -
echo "30c77785a8c3e6184808c9234fcb04ec6826d26619ed8da1b307c6131e4cb0bc  wsl-native/local/deploy.sh" | sha256sum -c -
echo "f85f4ec18853c0df94355548f309501d4aa2d9044bc7f17633cdc7527b16e5c3  wsl-native/local/inputs.sha256" | sha256sum -c -
echo "0b636cfc2926bb37ea3fd2f95b98e6bf9f33539199f65c6193b1a9ebd68630a2  wsl-native/local/layout.ld" | sha256sum -c -
echo "d5bb0bde5bf93943aec85be0a98574ff228036691d58bdf0ed2bfb0dfdb01310  wsl-native/local/native.py" | sha256sum -c -
echo "acad13d1f9d1ffd8c20e65d0e69034ee42dad98c2e74a65f0d881657a9e64bc9  wsl-native/local/stage-inputs.sh" | sha256sum -c -
echo "04c1857a7e6b9d4aff9938bc1010afedb0f15c9bf32ff26887e414a56ebd57f6  wsl-native/local/wsm" | sha256sum -c -
echo "55a4a36a341f472c62d4235f04089cc0824609693c5bba78ba741bb3f12689c0  $here/baseline-network/MODIFIED_FILE.tar.gz" | sha256sum -c -
tar -xzf "$here/baseline-network/MODIFIED_FILE.tar.gz"
rm -- "WSM-Local.cmd"
rm -- "wsl-native/local/README.md"
rm -- "wsl-native/local/abi.c"
rm -- "wsl-native/local/audit.py"
rm -- "wsl-native/local/deploy.sh"
rm -- "wsl-native/local/inputs.sha256"
rm -- "wsl-native/local/layout.ld"
rm -- "wsl-native/local/native.py"
rm -- "wsl-native/local/stage-inputs.sh"
rm -- "wsl-native/local/wsm"
