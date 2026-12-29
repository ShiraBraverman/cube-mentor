"""Builds the side-by-side "CubeMentor Beta" test APK.

It installs next to the Google Play version (application ID suffix `.beta`),
has no ads (a labeled empty box shows where each banner goes) and starts with
all 100 Cube Secrets revealed. Everything is
switched with `--dart-define` flags that are off by default, so normal builds
are not affected. The APK is copied to build/beta/CubeMentor-Beta.apk.

Usage: python tool/build_beta_apk.py [extra `flutter build apk` arguments]

Never pass --no-pub: it skips generating GeneratedPluginRegistrant.java, and an
APK without native plugins opens to a black screen. Pub works in git worktrees
too, because the Windows desktop target (whose plugin symlinks need Developer
Mode) is turned off for this build only.
"""

import json
import os
import pathlib
import shutil
import subprocess
import sys
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
FLAGS = [
    "BETA_APP",
    "DISABLE_ADS",
    "SHOW_BANNER_PLACEHOLDER",
    "UNLOCK_ALL_SECRETS",
]


def missing_plugins(apk: pathlib.Path) -> list[str]:
    """Native plugins the APK's plugin registrant does not register."""
    listed = json.loads((ROOT / ".flutter-plugins-dependencies").read_text("utf-8"))
    names = [
        plugin["name"]
        for plugin in listed["plugins"]["android"]
        if plugin["native_build"] and not plugin.get("dev_dependency")
    ]
    with zipfile.ZipFile(apk) as archive:
        dex = b"".join(
            archive.read(name) for name in archive.namelist() if name.endswith(".dex")
        )
    # The registrant's log message for each plugin survives R8 as a string.
    return [name for name in names if f"plugin {name},".encode() not in dex]


def main() -> int:
    if "--no-pub" in sys.argv[1:]:
        print("--no-pub would build an APK without native plugins (black screen)")
        return 1
    flutter = shutil.which("flutter")
    if flutter is None:
        print("flutter is not on PATH")
        return 1
    built = ROOT / "build/app/outputs/flutter-apk/app-release.apk"
    command = [flutter, "build", "apk", "--release"]
    command += [f"--dart-define={flag}=true" for flag in FLAGS]
    env = {**os.environ, "FLUTTER_WINDOWS": "false"}
    result = subprocess.run(command + sys.argv[1:], cwd=ROOT, env=env)
    if result.returncode != 0:
        return result.returncode
    missing = missing_plugins(built)
    if missing:
        print(f"Broken APK, native plugins not registered: {missing}")
        return 1
    target = ROOT / "build/beta/CubeMentor-Beta.apk"
    target.parent.mkdir(parents=True, exist_ok=True)
    # Moved, so a beta file never sits where a production APK is expected.
    shutil.move(built, target)
    print(f"Beta APK: {target}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
