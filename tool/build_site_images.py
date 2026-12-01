"""Builds the small, web-ready images of the landing page (docs/index.html)
from the UX board renders and the store art.

Usage (from the repository root, after `python tool/update_ux_board.py`):

    python tool/build_site_images.py

Writes docs/img/:
  * shot-<name>.webp   phone screenshots at 360 x 780 (docs/screens/ is
                       720 x 1560 PNG, far too heavy for a landing page);
  * icon-192.png, icon-512.png   app icon (favicon, apple-touch-icon);
  * og.jpg             1024 x 500 social preview (Open Graph / Twitter).

Requires Pillow (pip install pillow).
"""
import os
import sys

from PIL import Image

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
SCREENS = os.path.join(ROOT, 'docs', 'screens')
STORE = os.path.join(ROOT, 'store_assets')
OUT = os.path.join(ROOT, 'docs', 'img')

# Landing page name -> UX board render.
SHOTS = {
    'solve': '23_solver_fast.png',
    'solved': '41_solved_celebration.png',
    'scan': '05_scanner_camera.png',
    'academy': '44_academy_lessons.png',
}
# The board renders end in a placeholder ad strip; the page crops it off.
AD_STRIP = 100


def main():
    os.makedirs(OUT, exist_ok=True)
    total = 0
    for name, source in SHOTS.items():
        path = os.path.join(SCREENS, source)
        if not os.path.exists(path):
            sys.exit(f'missing {path}: run python tool/update_ux_board.py')
        with Image.open(path) as im:
            im = im.convert('RGB')
            w, h = im.size
            im = im.crop((0, 0, w, h - AD_STRIP))
            im = im.resize((360, round((h - AD_STRIP) * 360 / w)),
                           Image.LANCZOS)
            target = os.path.join(OUT, f'shot-{name}.webp')
            im.save(target, 'WEBP', quality=78, method=6)
            total += os.path.getsize(target)
    with Image.open(os.path.join(STORE, 'PLAY_ICON_512.png')) as icon:
        icon = icon.convert('RGBA')
        for size in (192, 512):
            target = os.path.join(OUT, f'icon-{size}.png')
            icon.resize((size, size), Image.LANCZOS).save(target,
                                                          optimize=True)
            total += os.path.getsize(target)
    with Image.open(os.path.join(STORE, 'FEATURE_GRAPHIC.png')) as fg:
        target = os.path.join(OUT, 'og.jpg')
        fg.convert('RGB').resize((1024, 500), Image.LANCZOS).save(
            target, 'JPEG', quality=84, optimize=True, progressive=True)
        total += os.path.getsize(target)
    print(f'wrote docs/img/: {len(SHOTS)} screenshots, icons and og.jpg '
          f'({total / 1e3:.0f} kB)')


if __name__ == '__main__':
    main()
