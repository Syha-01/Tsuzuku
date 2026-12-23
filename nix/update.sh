#!/usr/bin/env bash
# Writes nix/atlas.json from an Atlas release: its files, each with its address and hash.
#   nix/update.sh atlas-v1.9.0-beta-1
set -euo pipefail
tag=${1:?the release tag, atlas-vX.Y.Z}
gh api "repos/Syha-01/Tsuzuku/releases/tags/$tag" | python3 -c '
import base64, json, re, sys
r = json.load(sys.stdin)
kinds = {"appimage": r"\.AppImage$", "deb": r"amd64\.deb$", "setup": r"Setup-[\d.]+\.exe$", "portable": r"portable\.exe$", "zip": r"win-x64\.zip$"}
files = {}
for k, rx in kinds.items():
    a = next((a for a in r["assets"] if re.search(rx, a["name"])), None)
    if a:
        files[k] = {"url": a["browser_download_url"], "hash": "sha256-" + base64.b64encode(bytes.fromhex(a["digest"].removeprefix("sha256:"))).decode()}
assert "appimage" in files, "no AppImage in this release"
json.dump({"version": r["tag_name"].removeprefix("atlas-v"), "tag": r["tag_name"], "files": files}, sys.stdout, indent=2)
print()
' > "$(dirname "$0")/atlas.json.new"
mv "$(dirname "$0")/atlas.json.new" "$(dirname "$0")/atlas.json"
