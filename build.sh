#!/bin/bash
# Builds dist/ios-bridge. The source code and license are placed next to it, as the GPL requires.
set -euo pipefail
cd "$(dirname "$0")"
uv sync -q
uv run pyinstaller --noconfirm --clean --log-level ERROR --onedir --console --name ios-bridge \
  --collect-all pymobiledevice3 --collect-all pmd_pytcp --collect-all pmd_net_addr \
  --recursive-copy-metadata pymobiledevice3 --collect-all apple_compress --collect-all pyimg4 \
  --exclude-module jedi --exclude-module parso bridge.py
# jedi and parso are IPython's optional code completion (over 5,000 files of type stubs); the bridge never uses it
cp bridge.py pyproject.toml uv.lock LICENSE dist/ios-bridge/
# GPL: the exact versions of every library inside, and where their source code is
uv run --quiet python sources.py > dist/ios-bridge/SOURCES.txt
