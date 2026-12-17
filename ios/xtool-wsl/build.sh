#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")/.."

python3 prepare-webrtc.py

tools="$HOME/.local/opt"
swift="$HOME/.local/share/swiftly/toolchains/6.4.3/usr/bin"
export PATH="$PWD/xtool-wsl:$tools/sweetpad-cli-0.1.36:$swift:/usr/local/bin:/usr/bin:/bin"
export LD_LIBRARY_PATH="$tools/vitoconnect-xtool-deps/lib"
export VITOCONNECT_XCODE_REFERENCE="${VITOCONNECT_XCODE_REFERENCE:-$PWD/../../test-artifacts/xtool-wsl/xcode-reference/vitoconnect-0.1.38-135-unsigned.ipa}"

exec "$tools/vitoconnect-xtool/xtool" dev build --scheme vitoconnect --configuration release --ipa "$@"
