#!/usr/bin/env bash
# Publish the finished Windows and Linux builds of Umbral as a GitHub Release.
#   ./publish.sh 0.7.0 --package   only make the downloads, upload nothing
#   ./publish.sh 0.7.0             make the downloads, ask, then publish them
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
repo=Riptide404/umbral
ver=${1:?usage: ./publish.sh VERSION [--package]}
src=../umbral/builds/$ver/umbral-windows.zip
lin=../umbral/builds/$ver/umbral-linux.tar.gz
[ -f "$src" ] || { echo "No Windows build at $src"; exit 1; }
[ -f "$lin" ] || { echo "No Linux build at $lin"; exit 1; }

out=dist/$ver
mkdir -p "$out"
cp "$src" "$out/umbral-windows.zip"
python3 -I - "$out/umbral-windows.zip" licenses/* <<'PY'
import os, sys, zipfile
with zipfile.ZipFile(sys.argv[1], "a", zipfile.ZIP_DEFLATED) as z:
    for f in sys.argv[2:]:
        z.write(f, "Umbral/licenses/" + os.path.basename(f))
PY
python3 -I - "$lin" "$out/umbral-linux.tar.gz" licenses/* <<'PY'
import os, sys, tarfile
def own(t):
    t.uid = t.gid = 0; t.uname = t.gname = ""; return t
with tarfile.open(sys.argv[1]) as a, tarfile.open(sys.argv[2], "w:gz", compresslevel=9) as z:
    for m in a.getmembers():
        z.addfile(m, a.extractfile(m))
    for f in sys.argv[3:]:
        z.add(f, "Umbral/licenses/" + os.path.basename(f), filter=own)
PY
(cd "$out" && sha256sum umbral-windows.zip umbral-linux.tar.gz > SHA256SUMS.txt)
unzip -tq "$out/umbral-windows.zip"
unzip -l "$out/umbral-windows.zip"
tar tvzf "$out/umbral-linux.tar.gz"
[ "${2:-}" = --package ] && exit 0

read -rp "Publish v$ver publicly to github.com/$repo? [y/N] " a
[[ $a == [yY] ]] || { echo "Nothing uploaded."; exit 1; }
git push -u origin main
gh release create "v$ver" "$out/umbral-windows.zip" "$out/umbral-linux.tar.gz" "$out/SHA256SUMS.txt" \
  --repo "$repo" --target main --title "Umbral $ver" \
  --notes "Umbral $ver. Windows: download **umbral-windows.zip**, extract it and run umbral.exe. Linux: download **umbral-linux.tar.gz**, extract it and run umbral.x86_64. Everyone in a match needs the same version."
