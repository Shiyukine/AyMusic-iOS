"""Create the AltStore / SideStore source for a built IPA.

Usage: make_altstore_source.py <app> <ipa> <download url> <icon url> <output>

The version and the permissions are read from the built app, because AltStore and SideStore refuse to install an IPA
which doesn't match its source.
"""
import datetime
import hashlib
import json
import os
import plistlib
import sys

app, ipa, download_url, icon_url, output = sys.argv[1:]

with open(os.path.join(app, "Info.plist"), "rb") as f:
    info = plistlib.load(f)
with open(ipa, "rb") as f:
    sha256 = hashlib.sha256(f.read()).hexdigest()

source = {
    "name": "AyMusic",
    "iconURL": icon_url,
    "website": "https://github.com/Shiyukine/AyMusic-iOS",
    "apps": [
        {
            "name": "AyMusic",
            "bundleIdentifier": info["CFBundleIdentifier"],
            "developerName": "Shiyukine",
            "subtitle": "Playlists with music from multiple platforms",
            "localizedDescription": "AyMusic allows you to create playlists with music on Spotify, Youtube, Deezer, "
            "Soundcloud, Bandcamp and locally from your mobile.",
            "iconURL": icon_url,
            "category": "entertainment",
            "versions": [
                {
                    "version": info["CFBundleShortVersionString"],
                    "buildVersion": info["CFBundleVersion"],
                    "date": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%d"),
                    "downloadURL": download_url,
                    "size": os.path.getsize(ipa),
                    "sha256": sha256,
                    "minOSVersion": info["MinimumOSVersion"],
                }
            ],
            "appPermissions": {
                # AyMusic.entitlements is empty. List the entitlements here if some are added to it.
                "entitlements": [],
                "privacy": {key: value for key, value in info.items() if key.endswith("UsageDescription")},
            },
        }
    ],
}

with open(output, "w") as f:
    json.dump(source, f, indent=2)
