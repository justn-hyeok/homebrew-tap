"""Refresh the ghplus formula from the latest public stable release."""
import hashlib
import io
import json
import os
import re
import tarfile
from pathlib import Path
from urllib.request import Request, urlopen

repo = "justn-hyeok/ghplus"
base = f"https://github.com/{repo}/archive/refs/tags/"
formula = Path("Formula/ghplus.rb")
text = formula.read_text()
pattern = rf'^  url "{re.escape(base)}(v[0-9.]+)\.tar\.gz"\n  sha256 "[a-f0-9]{{64}}"$'
pins = list(re.finditer(pattern, text, re.M))
if len(pins) != 1:
    raise SystemExit("Expected one ghplus source and checksum")
pin = pins[0]


def version(tag):
    if not re.fullmatch(r"v(0|[1-9][0-9]*)(\.(0|[1-9][0-9]*)){2}", tag):
        raise SystemExit("Expected a stable vX.Y.Z tag")
    return tuple(map(int, tag[1:].split(".")))


request = Request(f"https://api.github.com/repos/{repo}/releases/latest")
if token := os.environ.get("GH_TOKEN"):
    request.add_unredirected_header("Authorization", f"Bearer {token}")
with urlopen(request, timeout=30) as response:
    release = json.load(response)
tag = release["tag_name"]
if release["draft"] or release["prerelease"]:
    raise SystemExit("Expected a published stable release")
if version(tag) <= version(pin[1]):
    print("Formula already current or newer")
    raise SystemExit(0)

url = f"{base}{tag}.tar.gz"
with urlopen(url, timeout=60) as response:
    source = response.read()
with tarfile.open(fileobj=io.BytesIO(source), mode="r:gz") as archive:
    schema = archive.extractfile(f"ghplus-{tag[1:]}/internal/agent/schema.go").read()
if f'const Version = "{tag[1:]}"'.encode() not in schema.splitlines():
    raise SystemExit("Source version does not match release")

digest = hashlib.sha256(source).hexdigest()
new = f'  url "{url}"\n  sha256 "{digest}"'
formula.write_text(text[:pin.start()] + new + text[pin.end():])
print(f"Updated ghplus to {tag}")
