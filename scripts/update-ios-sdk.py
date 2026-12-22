#!/usr/bin/env -S pipx run
# /// script
# dependencies = ["requests==2.34.2"]
# ///

"""Pin the iOS SDK to the static XCFrameworks in a public Transact release."""

import re
import sys
from pathlib import Path

import requests

if len(sys.argv) != 2 or not re.fullmatch(r"v?[0-9]+[.][0-9]+[.][0-9]+", sys.argv[1]):
    sys.exit("Expected a release version such as 3.39.0")

version = sys.argv[1].lstrip("v")
base = "https://github.com/atomicfi/atomic-transact-ios/releases/download"
response = requests.get(f"{base}/{version}/checksums.txt", timeout=30)
response.raise_for_status()
entries = [line.split() for line in response.text.splitlines()]

root = Path(__file__).resolve().parents[1]
manifest = root / "ios/Package.swift"
swift = manifest.read_text()
for name in ("AtomicTransact", "MuppetIOS", "Uplink"):
    asset = f"{name}.xcframework.zip"
    matches = [row for row in entries if row and row[-1] == asset]
    if len(matches) != 1 or len(matches[0]) != 2 or not re.fullmatch("[0-9a-f]{64}", matches[0][0]):
        sys.exit(f"Expected one valid SHA-256 for {asset} in release {version}")

    pattern = (
        rf'(\.binaryTarget\(\s*name:\s*"{name}",\s*url:\s*")'
        rf'{re.escape(base)}/[^/"]+/{re.escape(asset)}(",\s*checksum:\s*")[^"]*"'
    )
    swift, count = re.subn(pattern, rf'\g<1>{base}/{version}/{asset}\g<2>{matches[0][0]}"', swift)
    if count != 1:
        sys.exit(f"Expected one binary target for {name} in {manifest}")

podspec = root / "atomicfi_transact_react_native.podspec"
ruby, count = re.subn(
    r'(kind:\s*"exactVersion",\s*version:\s*")[^"]+"',
    rf'\g<1>{version}"',
    podspec.read_text(),
)
if count != 1:
    sys.exit(f"Expected one exact SwiftPM version in {podspec}")
podspec.write_text(ruby)

manifest.write_text(swift)
print(f"Transact iOS SDK pinned to {version}")
