"""Refresh the sshift formula from the latest public stable release."""
import hashlib
import json
import re
from pathlib import Path
from urllib.request import urlopen

repo = "justn-hyeok/sshift"
base = f"https://github.com/{repo}/releases/download/"
formula = Path("Formula/sshift.rb")
text = formula.read_text()
pattern = (
    rf'^  url "{re.escape(base)}(v[^"/]+)/(sshift-[^"/]+-macos-arm64\.tar\.gz)"'
    r'\n  sha256 "[a-f0-9]{64}"$'
)
pins = list(re.finditer(pattern, text, re.M))
if len(pins) != 1:
    raise SystemExit("Expected one sshift release archive and checksum")
pin = pins[0]
pinned_tag = pin.group(1)
asset_name = pin.group(2)


def version(tag):
    if not re.fullmatch(r"v(0|[1-9][0-9]*)(\.(0|[1-9][0-9]*)){2}", tag):
        raise SystemExit("Expected a stable vX.Y.Z tag")
    return tuple(map(int, tag[1:].split(".")))


version(pinned_tag)
if asset_name != f"sshift-{pinned_tag[1:]}-macos-arm64.tar.gz":
    raise SystemExit("Expected the macOS arm64 release archive for the pinned tag")

with urlopen(f"https://api.github.com/repos/{repo}/releases/latest", timeout=30) as response:
    release = json.load(response)
tag = release["tag_name"]
if release["draft"] or release["prerelease"]:
    raise SystemExit("Expected a published stable release")
if version(tag) <= version(pinned_tag):
    print("Formula already current or newer")
    raise SystemExit(0)

asset_name = f"sshift-{tag[1:]}-macos-arm64.tar.gz"
assets = {asset["name"]: asset for asset in release["assets"]}
if asset_name not in assets:
    raise SystemExit("Expected the macOS arm64 release archive")
checksum_asset = assets.get(f"{asset_name}.sha256")
if checksum_asset is None:
    raise SystemExit("Expected a matching asset checksum file")
with urlopen(checksum_asset["browser_download_url"], timeout=30) as response:
    checksum_text = response.read().decode("utf-8")
fields = checksum_text.split()
matched = len(fields) == 2 and fields[1].lstrip("*") == asset_name
digest = fields[0] if matched else None
if digest is None or not re.fullmatch(r"[a-f0-9]{64}", digest):
    raise SystemExit("Expected a matching asset checksum file")

url = f"{base}{tag}/{asset_name}"
with urlopen(url, timeout=60) as response:
    source = response.read()
if hashlib.sha256(source).hexdigest() != digest:
    raise SystemExit("Downloaded archive does not match the checksum file")
new = f'  url "{url}"\n  sha256 "{digest}"'
formula.write_text(text[:pin.start()] + new + text[pin.end():])
print(f"Updated sshift to {tag}")
