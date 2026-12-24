#!/usr/bin/env bash
# Publish a finished Windows build of Umbral as a GitHub Release.
#   ./publish.sh 0.7.0 --package   only make the zip, upload nothing
#   ./publish.sh 0.7.0             make the zip, ask, then publish it
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
repo=Riptide404/umbral
ver=${1:?usage: ./publish.sh VERSION [--package]}
src=../umbral/builds/$ver/umbral-windows.zip
[ -f "$src" ] || { echo "No Windows build at $src"; exit 1; }

out=dist/$ver
mkdir -p "$out"
cp "$src" "$out/umbral-windows.zip"
python3 -I - "$out/umbral-windows.zip" licenses/* <<'PY'
import os, sys, zipfile
with zipfile.ZipFile(sys.argv[1], "a", zipfile.ZIP_DEFLATED) as z:
    for f in sys.argv[2:]:
        z.write(f, "Umbral/licenses/" + os.path.basename(f))
PY
(cd "$out" && sha256sum umbral-windows.zip > SHA256SUMS.txt)
unzip -tq "$out/umbral-windows.zip"
unzip -l "$out/umbral-windows.zip"
[ "${2:-}" = --package ] && exit 0

read -rp "Publish v$ver publicly to github.com/$repo? [y/N] " a
[[ $a == [yY] ]] || { echo "Nothing uploaded."; exit 1; }
git push -u origin main
gh release create "v$ver" "$out/umbral-windows.zip" "$out/SHA256SUMS.txt" \
  --repo "$repo" --target main --title "Umbral $ver" \
  --notes "Windows build of Umbral $ver. Download **umbral-windows.zip**, extract it and run umbral.exe. Everyone in a match needs the same version."
