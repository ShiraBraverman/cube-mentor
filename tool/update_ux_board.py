"""Re-captures the UX board screenshots and validates docs/ for GitHub Pages.

Usage (from the repository root):

    python tool/update_ux_board.py            # re-capture + optimize + check
    python tool/update_ux_board.py --check    # only validate docs/ (CI)

Re-capturing runs the screenshot test, which renders every screen of the
app from the real widgets into docs/screens/*.png (720 x 1560):

    flutter test test/screenshots/ux_screen_map_test.dart --update-goldens

The check (no dependencies, also run by .github/workflows/deploy_ux_board.yml)
fails when:
  * an image the board references is missing, or a screenshot in
    docs/screens/ is not used by the board;
  * a screenshot is not a 720 x 1560 PNG;
  * an arrow in docs/board/index.html (the board, served at /board/)
    points at a screen id that does not exist, or a screen has no arrow in
    or out;
  * a page uses a root-absolute path ("/...") that would break under the
    /cube-mentor/ GitHub Pages subpath;
  * the board's script does not parse (checked with `node --check` when
    Node.js is installed, as on the GitHub runners);
  * the landing page docs/index.html, docs/llms.txt, the old
    docs/ux_screen_map.html redirect to board/ or docs/.nojekyll is
    missing, or a local link on the landing page points at nothing.

Optional: with Pillow installed (pip install pillow) the PNGs are
re-encoded losslessly with optimize=True to keep docs/ small.
"""
import argparse
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..'))
DOCS = os.path.join(ROOT, 'docs')
BOARD = os.path.join(DOCS, 'board', 'index.html')
OLD_BOARD = os.path.join(DOCS, 'ux_screen_map.html')
LLMS = os.path.join(DOCS, 'llms.txt')
INDEX = os.path.join(DOCS, 'index.html')
SCREENS = os.path.join(DOCS, 'screens')
TEST = 'test/screenshots/ux_screen_map_test.dart'
SIZE = (720, 1560)


def capture():
    flutter = shutil.which('flutter') or shutil.which('flutter.bat')
    if not flutter:
        sys.exit('flutter is not on PATH')
    print(f'Rendering screens with {TEST} ...')
    result = subprocess.run(
        [flutter, 'test', TEST, '--update-goldens'], cwd=ROOT)
    if result.returncode:
        sys.exit('Screenshot test failed; docs/screens was not fully updated.')


def optimize():
    try:
        from PIL import Image
    except ImportError:
        print('Pillow not installed: skipping PNG optimization.')
        return
    before = after = 0
    for name in sorted(os.listdir(SCREENS)):
        if not name.endswith('.png'):
            continue
        path = os.path.join(SCREENS, name)
        before += os.path.getsize(path)
        with Image.open(path) as im:
            im.load()
            im.convert('RGB').save(path, optimize=True)
        after += os.path.getsize(path)
    print(f'Optimized PNGs: {before / 1e6:.1f} MB -> {after / 1e6:.1f} MB')


def png_size(path):
    with open(path, 'rb') as f:
        head = f.read(24)
    if head[:8] != b'\x89PNG\r\n\x1a\n':
        return None
    return struct.unpack('>II', head[16:24])


def script_errors(html):
    """Syntax errors in the inline scripts of [html], via `node --check`
    (skipped when Node.js is not installed)."""
    node = shutil.which('node')
    if not node:
        print('node not found: skipping the board script syntax check')
        return []
    code = '\n'.join(re.findall(r'<script>(.*?)</script>', html, re.S))
    with tempfile.NamedTemporaryFile('w', suffix='.js', delete=False,
                                     encoding='utf-8') as f:
        f.write(code)
    try:
        result = subprocess.run([node, '--check', f.name],
                                capture_output=True, text=True)
    finally:
        os.unlink(f.name)
    if result.returncode == 0:
        return []
    detail = ' | '.join(result.stderr.strip().splitlines()[:4])
    return [f'board/index.html script does not parse: {detail}']


def check():
    errors = []
    board = open(BOARD, encoding='utf-8').read()

    errors += script_errors(board)
    if "'../screens/'" not in board:
        errors.append('board/index.html must load screenshots from ../screens/')
    referenced = set(re.findall(r"S\('[^']+',\s*'([^']+)'", board))
    referenced = {f'{name}.png' for name in referenced}
    files = {n for n in os.listdir(SCREENS) if n.endswith('.png')}
    for name in sorted(referenced - files):
        errors.append(f'missing screenshot docs/screens/{name}')
    for name in sorted(files - referenced):
        errors.append(f'docs/screens/{name} is not on the board')
    for name in sorted(files & referenced):
        size = png_size(os.path.join(SCREENS, name))
        if size != SIZE:
            errors.append(f'docs/screens/{name} is {size}, expected {SIZE}')

    ids = re.findall(r"S\('([^']+)',", board)
    if len(ids) != len(set(ids)):
        errors.append('duplicate screen ids on the board')
    edges = re.findall(r"E\('([^']+)',\s*'([^']+)'", board)
    linked = set()
    for a, b in edges:
        for end in (a, b):
            if end not in ids:
                errors.append(f"arrow {a} -> {b}: unknown screen '{end}'")
        linked.update((a, b))
    for screen in ids:
        if screen not in linked:
            errors.append(f"screen '{screen}' has no arrow in or out")

    for page in (BOARD, INDEX, OLD_BOARD):
        html = open(page, encoding='utf-8').read()
        for attr in re.findall(r'''(?:src|href)=["'](/[^/][^"']*)''', html):
            errors.append(f'{os.path.basename(page)}: root-absolute path {attr} '
                          'breaks under the GitHub Pages subpath')
    index = open(INDEX, encoding='utf-8').read()
    for needle in ('application/ld+json', '"SoftwareApplication"',
                   '"FAQPage"', 'og:title', 'twitter:card'):
        if needle not in index:
            errors.append(f'docs/index.html (landing page) lacks {needle}')
    for link in re.findall(r'''(?:src|href)=["']([^"'#:]+)["']''', index):
        target = os.path.join(DOCS, link.split('?')[0])
        if link.endswith('/'):
            target = os.path.join(target, 'index.html')
        if not os.path.exists(target):
            errors.append(f'docs/index.html links to missing {link}')
    if not os.path.exists(LLMS):
        errors.append('docs/llms.txt is missing')
    if 'board/' not in open(OLD_BOARD, encoding='utf-8').read():
        errors.append('docs/ux_screen_map.html does not redirect to board/')
    if not os.path.exists(os.path.join(DOCS, '.nojekyll')):
        errors.append('docs/.nojekyll is missing')

    if errors:
        print('UX board check failed:')
        for e in errors:
            print('  -', e)
        sys.exit(1)
    print(f'UX board OK: {len(ids)} screens, {len(edges)} arrows, '
          f'{len(files)} screenshots.')


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--check', action='store_true',
                        help='only validate docs/ (no re-capture)')
    args = parser.parse_args()
    if not args.check:
        capture()
        optimize()
    check()


if __name__ == '__main__':
    main()
