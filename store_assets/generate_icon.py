"""Deterministic generator for the CubeMentor app icon: a 3x3 cube seen
through a real perspective camera (front face dominant, top and right
face receding), framed by four camera-viewfinder corner brackets with a
cyan scan beam across the front face, on a navy-indigo radial gradient.
Every point is computed, nothing is drawn by hand or by a model, so
re-running it always gives the same pixels.

Geometry
  * The cube is [-1, 1]^3 with sphere-rounded edges (radius CORNER). A
    pinhole camera (45 mm lens on a 36 mm frame, i.e. f = 2.5 half-frames)
    sits CAM_DIST from the cube center, orbited CAM_YAW to the right and
    CAM_PITCH above, so the green front face covers about two thirds of
    the cube's area and white (top) and red (right) recede naturally.
  * The silhouette is the convex hull of the projected corner spheres;
    the visible strip between it and the flat faces is the rounded
    (bevelled) plastic edge.
  * Each flat face is drawn as a square texture (body, rounded glossy
    tiles, tile shadows) and mapped onto its projected quad with the exact
    homography of that plane (Pillow PERSPECTIVE), so tiles foreshorten
    correctly.
  * The ground shadow is the bottom face projected onto the floor plane,
    shifted away from the key light, and blurred.
  * Everything is rendered at SS x and downsampled for clean edges.

Outputs (run from the repository root):

    python store_assets/generate_icon.py [--preview DIR]

  assets/icon/app_icon{,_foreground,_background}.png   1024 masters
      (also the flutter_launcher_icons sources, see pubspec.yaml)
  android/app/src/main/res/mipmap-*/ic_launcher{,_round}.png
  android/app/src/main/res/drawable-*/ic_launcher_{foreground,background}.png
  ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png
  windows/runner/resources/app_icon.ico
  store_assets/PLAY_ICON_512.png                       Play hi-res icon
  docs/favicon.ico, docs/img/icon-{32,180,192,512}.png landing page

Safe zone: the adaptive foreground sits behind a 16% inset
(mipmap-anydpi-v26), so it spans the 72 dp visible area. The farthest
point of the emblem (the rounded bracket corners) is EMBLEM_RADIUS = 0.40
of that area from the center (28.8 dp), inside the 33 dp safe circle, so
no launcher mask can clip it. The script asserts this.

`draw_emblem()` is reused by the feature graphics
(store_assets/generate_play_assets.py, tool/generate_feature_graphic.py).

Requires Pillow.
"""
import argparse
import json
import math
import os

from PIL import Image, ImageChops, ImageDraw, ImageEnhance, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SS = 4                      # supersampling factor

# ---------------------------------------------------------------- palette --

BODY = (0x12, 0x16, 0x1F)       # matte charcoal plastic (flat faces)
BEVEL = (0x22, 0x29, 0x37)      # the rounded edges catch a little light
BG_CENTER = (0x1E, 0x1B, 0x4B)  # indigo
BG_EDGE = (0x0B, 0x11, 0x20)    # deep navy
GLOW = (99, 102, 241)           # soft indigo glow behind the cube
CYAN = (34, 211, 238)           # scan beam / bracket glow
CYAN_CORE = (224, 252, 255)
BRACKET = (232, 249, 255)       # white with a cyan tint

# Sticker colors: (lit, base).
COLORS = {
    'W': ((0xFF, 0xFF, 0xFF), (0xF1, 0xF5, 0xF9)),
    'G': ((0x22, 0xC5, 0x5E), (0x16, 0xA3, 0x4A)),
    'R': ((0xEF, 0x44, 0x44), (0xDC, 0x26, 0x26)),
    'Y': ((0xFD, 0xE0, 0x47), (0xFA, 0xCC, 0x15)),
    'B': ((0x3B, 0x82, 0xF6), (0x25, 0x63, 0xEB)),
    'O': ((0xFB, 0x92, 0x3C), (0xF9, 0x73, 0x16)),
}

# Sticker grids in texture order (rows top->bottom, columns left->right;
# see face_quads). Centers stay authentic (F green, U white, R red); the
# blue sticker on the front face's bottom row is mid-solve. Every visible
# corner and edge must exist on a real cube: check_pieces() asserts it.
GRIDS = {
    'F': ['GGG', 'GGG', 'GBG'],
    'U': ['WWW', 'WWW', 'WWW'],
    'R': ['RRR', 'RRR', 'RRR'],
}
# The 8 corner pieces of a standard cube, stickers in clockwise order.
CORNERS = ('WRG', 'WGO', 'WOB', 'WBR', 'YGR', 'YOG', 'YBO', 'YRB')
OPPOSITE = {'W': 'Y', 'Y': 'W', 'R': 'O', 'O': 'R', 'B': 'G', 'G': 'B'}
# Studio key light from the upper left front: right face in soft shade.
SHADE = {'F': 1.0, 'U': 1.0, 'R': 0.84}

# Camera.
FOCAL = 45 / 18            # 45 mm lens, 36 mm frame -> half-frame units
CAM_DIST = 6.5             # cube half-edges from the cube center
CAM_YAW = 22.0             # degrees to the right
CAM_PITCH = 23.0           # degrees above
CORNER = 0.07              # edge rounding radius (half-edge = 1)

# Tile proportions on a face texture of size T.
MARGIN = 0.035
GAP = 0.042
RADIUS = 0.16              # tile corner radius, fraction of tile size

# Emblem layout, fractions of the emblem unit (= the visible icon width).
BRACKET_HALF = 0.30        # half side of the bracket square
BRACKET_R = 0.065          # outer corner radius
BRACKET_T = 0.026          # stroke width
BRACKET_ARM = 0.115        # arm length from the corner
CUBE_HALF = 0.22           # the cube (with bevel) fits this half box
CUBE_LIFT = 0.018          # raise the cube to balance its ground shadow
BEAM_V = 0.56              # beam height on the front face (0 top, 1 bottom)
EMBLEM_RADIUS = 0.40       # asserted max distance of any emblem pixel
SAFE_RADIUS = 33 / 72      # Android 66 dp safe circle / 72 dp visible area

ADAPTIVE_VISIBLE = 0.68    # 1 - 2 * 16% inset (mipmap-anydpi-v26)


def lerp(c0, c1, t):
    return tuple(round(a + (b - a) * t) for a, b in zip(c0, c1))


def _vgradient(w, h, top, bottom):
    ramp = Image.linear_gradient('L').resize((max(1, w), max(1, h)))
    return Image.composite(Image.new('RGB', (w, h), bottom),
                           Image.new('RGB', (w, h), top), ramp)


def _alpha_ramp(w, h, a0, a1):
    """L image fading from alpha a0 (top) to a1 (bottom)."""
    ramp = Image.linear_gradient('L').resize((max(1, w), max(1, h)))
    return ramp.point(lambda v: round(a0 + (a1 - a0) * v / 255))


def check_pieces():
    """Asserts that the visible edges and the front corner are pieces of a
    real cube (no opposite or repeated colors, corner not mirrored)."""
    f, u, r = GRIDS['F'], GRIDS['U'], GRIDS['R']
    for i in range(3):
        for a, b in ((u[2][i], f[0][i]), (f[i][2], r[i][0]),
                     (u[2 - i][2], r[0][i])):
            assert a != b and OPPOSITE[a] != b, f'impossible edge {a}{b}'
    corner = u[2][2] + r[0][0] + f[0][2]  # clockwise from the top
    assert any(corner in c + c for c in CORNERS), f'impossible corner {corner}'


# ----------------------------------------------------------------- camera --

def _rotate(p):
    """World -> camera: orbit the cube by -yaw about y, then pitch about x
    (so the right and top faces turn toward the camera on +z)."""
    x, y, z = p
    t = math.radians(-CAM_YAW)
    x, z = x * math.cos(t) + z * math.sin(t), -x * math.sin(t) + z * math.cos(t)
    f = math.radians(CAM_PITCH)
    y, z = y * math.cos(f) - z * math.sin(f), y * math.sin(f) + z * math.cos(f)
    return x, y, z


def project(p):
    """Pinhole projection, screen y down, in half-frame units."""
    x, y, z = _rotate(p)
    depth = CAM_DIST - z
    return FOCAL * x / depth, -FOCAL * y / depth


def face_quads(inset):
    """3D corners (texture TL, TR, BR, BL) of each face's flat region."""
    a = 1 - inset
    return {
        'F': [(-a, a, 1), (a, a, 1), (a, -a, 1), (-a, -a, 1)],
        'U': [(-a, 1, -a), (a, 1, -a), (a, 1, a), (-a, 1, a)],
        'R': [(1, a, a), (1, a, -a), (1, -a, -a), (1, -a, a)],
    }


def _hull(points):
    pts = sorted(set(points))
    if len(pts) < 3:
        return pts

    def cross(o, a, b):
        return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])
    lower, upper = [], []
    for p in pts:
        while len(lower) >= 2 and cross(lower[-2], lower[-1], p) <= 0:
            lower.pop()
        lower.append(p)
    for p in reversed(pts):
        while len(upper) >= 2 and cross(upper[-2], upper[-1], p) <= 0:
            upper.pop()
        upper.append(p)
    return lower[:-1] + upper[:-1]


def silhouette():
    """Projected outline of the rounded cube (hull of its corner spheres)."""
    c = 1 - CORNER
    pts = []
    for sx in (-1, 1):
        for sy in (-1, 1):
            for sz in (-1, 1):
                for i in range(24):
                    th = 2 * math.pi * i / 24
                    for j in range(1, 12):
                        ph = math.pi * j / 12
                        pts.append(project((
                            sx * c + CORNER * math.sin(ph) * math.cos(th),
                            sy * c + CORNER * math.cos(ph),
                            sz * c + CORNER * math.sin(ph) * math.sin(th))))
    return _hull(pts)


def _area(poly):
    return abs(sum(poly[i][0] * poly[i - 1][1] - poly[i - 1][0] * poly[i][1]
                   for i in range(len(poly)))) / 2


def face_shares():
    """Share of the projected cube area covered by each full face."""
    quads = {k: [project(p) for p in q] for k, q in face_quads(0).items()}
    areas = {k: _area(q) for k, q in quads.items()}
    total = sum(areas.values())
    return {k: v / total for k, v in areas.items()}


def _homography(src, dst):
    """Coefficients (a..h) mapping dst points to src points, the form
    Image.transform(PERSPECTIVE) expects (output -> input)."""
    rows, rhs = [], []
    for (u, v), (x, y) in zip(src, dst):
        rows.append([x, y, 1, 0, 0, 0, -x * u, -y * u])
        rhs.append(u)
        rows.append([0, 0, 0, x, y, 1, -x * v, -y * v])
        rhs.append(v)
    n = 8
    m = [r + [b] for r, b in zip(rows, rhs)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(m[r][col]))
        m[col], m[piv] = m[piv], m[col]
        for r in range(n):
            if r != col:
                k = m[r][col] / m[col][col]
                m[r] = [a - k * b for a, b in zip(m[r], m[col])]
    return [m[i][n] / m[i][i] for i in range(n)]


# ------------------------------------------------------------------ faces --

def face_texture(face, T):
    """The flat face: charcoal body, tile drop shadows, rounded glossy
    tiles. Returns an opaque RGBA image of T x T."""
    tex = Image.new('RGB', (T, T), BODY)
    m, g = MARGIN * T, GAP * T
    s = (T - 2 * m - 2 * g) / 3
    r = RADIUS * s
    boxes = []
    for row in range(3):
        for col in range(3):
            x0 = m + col * (s + g)
            y0 = m + row * (s + g)
            boxes.append((row, col, (x0, y0, x0 + s, y0 + s)))

    shadow = Image.new('L', (T, T), 0)
    sd = ImageDraw.Draw(shadow)
    off = 0.035 * s
    for _, _, (x0, y0, x1, y1) in boxes:
        sd.rounded_rectangle((x0 + off * 0.4, y0 + off, x1 + off * 0.4,
                              y1 + off), radius=r, fill=170)
    shadow = shadow.filter(ImageFilter.GaussianBlur(0.05 * s))
    tex.paste((0, 0, 0), (0, 0), shadow)

    for row, col, (x0, y0, x1, y1) in boxes:
        light, base = COLORS[GRIDS[face][row][col]]
        ix0, iy0 = math.floor(x0), math.floor(y0)
        w, h = math.ceil(x1) - ix0, math.ceil(y1) - iy0
        # Face-wide light falloff (lit top, base color at the bottom).
        t0, t1 = y0 / T, y1 / T
        if face == 'U':  # top face: soft back-to-front falloff
            t0, t1 = 0.5 * t0, 0.5 * t1
        tile = _vgradient(w, h, lerp(light, base, t0), lerp(light, base, t1))
        tile.paste((0, 0, 0), (0, 0), _alpha_ramp(w, h, 0, 24))
        sheen = Image.new('L', (w, h), 0)
        sheen.paste(_alpha_ramp(w, round(h * 0.5), 64, 0), (0, 0))
        hl = Image.new('L', (w, h), 0)
        ImageDraw.Draw(hl).rounded_rectangle(
            (x0 - ix0 + 0.16 * s, y0 - iy0 + 0.065 * s,
             x1 - ix0 - 0.16 * s, y0 - iy0 + 0.115 * s),
            radius=0.025 * s, fill=160)
        hl = hl.filter(ImageFilter.GaussianBlur(0.008 * s))
        tile.paste((255, 255, 255), (0, 0), sheen)
        tile.paste((255, 255, 255), (0, 0), hl)
        mask = Image.new('L', (w, h), 0)
        ImageDraw.Draw(mask).rounded_rectangle(
            (x0 - ix0, y0 - iy0, x1 - ix0, y1 - iy0), radius=r, fill=255)
        tex.paste(tile, (ix0, iy0), mask)

    if SHADE[face] != 1.0:
        tex = ImageEnhance.Brightness(tex).enhance(SHADE[face])
    return tex.convert('RGBA')


# ----------------------------------------------------------------- emblem --

def _fit():
    """Scale and offset taking projected units to emblem units (cube
    centered at the origin, its bounding box CUBE_HALF on its long side,
    raised by CUBE_LIFT)."""
    hull = silhouette()
    xs, ys = [p[0] for p in hull], [p[1] for p in hull]
    k = CUBE_HALF / (max(max(xs) - min(xs), max(ys) - min(ys)) / 2)
    mx, my = (max(xs) + min(xs)) / 2, (max(ys) + min(ys)) / 2
    return lambda p: (k * (p[0] - mx), k * (p[1] - my) - CUBE_LIFT)


def _beam_mask(N, px, y, x0, x1, height, alpha, blur):
    """A horizontal bar faded toward both ends."""
    m = Image.new('L', (N, N), 0)
    ImageDraw.Draw(m).rounded_rectangle((x0, y - height / 2, x1,
                                         y + height / 2),
                                        radius=height / 2, fill=alpha)
    if blur:
        m = m.filter(ImageFilter.GaussianBlur(blur))
    ends = Image.new('L', (N, N), 0)
    ed = ImageDraw.Draw(ends)
    steps = 64
    for i in range(steps):
        xa = x0 + (x1 - x0) * i / steps
        xb = x0 + (x1 - x0) * (i + 1) / steps
        ed.rectangle((xa, 0, xb, N), fill=round(
            255 * math.sin(math.pi * (i + 0.5) / steps) ** 0.5))
    return ImageChops.multiply(m, ends)


def _tint(img, color, mask):
    """Alpha-composites [color] through [mask] (paste() would blend the
    color with transparent black and darken soft edges)."""
    layer = Image.new('RGBA', img.size, color + (0,))
    layer.putalpha(mask)
    img.alpha_composite(layer)


def emblem_sprite(unit, ss=SS):
    """RGBA square of side [unit] px: brackets, ground shadow, cube and scan
    beam centered in it (no background, no glow)."""
    N = round(unit * ss)
    U = N  # emblem unit in supersampled px
    c = N / 2
    fit = _fit()

    def px(p3):
        x, y = fit(project(p3))
        return (c + U * x, c + U * y)

    img = Image.new('RGBA', (N, N), (0, 0, 0, 0))

    # Ground shadow: the bottom face on the floor plane (y = -1), widened
    # and nudged right, away from the key light; plus a tight contact
    # shadow along the bottom edges.
    sh = Image.new('L', (N, N), 0)
    sd = ImageDraw.Draw(sh)
    floor = [px((x * 1.12 + 0.06, -1.0, z * 1.08))
             for x, z in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    sd.polygon(floor, fill=150)
    sh = sh.filter(ImageFilter.GaussianBlur(0.04 * U))
    contact = Image.new('L', (N, N), 0)
    ImageDraw.Draw(contact).polygon(
        [px((x * 1.04, -1.0, z * 1.04))
         for x, z in ((-1, -1), (1, -1), (1, 1), (-1, 1))], fill=230)
    sh = ImageChops.lighter(
        sh, contact.filter(ImageFilter.GaussianBlur(0.012 * U)))
    _tint(img, (1, 3, 10), sh)

    # Body: rounded silhouette (the bevel) under the flat faces.
    hull = [(c + U * x, c + U * y) for x, y in map(fit, silhouette())]
    sil = Image.new('L', (N, N), 0)
    ImageDraw.Draw(sil).polygon(hull, fill=255)
    # Bevel light: brighter toward the top of the silhouette.
    ys = [p[1] for p in hull]
    grad = _vgradient(N, round(max(ys) - min(ys)), BEVEL, BODY)
    shade = Image.new('RGB', (N, N), BODY)
    shade.paste(grad, (0, round(min(ys))))
    body = shade.convert('RGBA')
    body.putalpha(sil)
    img.alpha_composite(body)

    T = round(U * CUBE_HALF * 1.2)
    quads = face_quads(CORNER)
    tex_corners = [(0, 0), (T, 0), (T, T), (0, T)]
    for face in ('U', 'R', 'F'):
        dst = [px(p) for p in quads[face]]
        coeffs = _homography(tex_corners, dst)
        warped = face_texture(face, T).transform(
            (N, N), Image.PERSPECTIVE, coeffs, resample=Image.BICUBIC)
        # Clip to the exact quad (the transform repeats edge texels).
        qm = Image.new('L', (N, N), 0)
        ImageDraw.Draw(qm).polygon(dst, fill=255)
        warped.putalpha(ImageChops.multiply(warped.getchannel('A'), qm))
        img.alpha_composite(warped)

    # Scan beam across the front face, plus a faint scanned veil above it.
    f = [px(p) for p in face_quads(CORNER)['F']]
    left_x = f[0][0] + (f[3][0] - f[0][0]) * BEAM_V
    right_x = f[1][0] + (f[2][0] - f[1][0]) * BEAM_V
    by = (f[0][1] + (f[3][1] - f[0][1]) * BEAM_V
          + f[1][1] + (f[2][1] - f[1][1]) * BEAM_V) / 2
    over = 0.06 * U
    x0, x1 = left_x - over, right_x + over
    veil = Image.new('L', (N, N), 0)
    vh = round(0.10 * U)
    veil.paste(_alpha_ramp(N, vh, 0, 46), (0, round(by - vh)))
    fm = Image.new('L', (N, N), 0)
    ImageDraw.Draw(fm).polygon(f, fill=255)
    _tint(img, CYAN, ImageChops.multiply(veil, fm))
    for height, alpha, blur, color in ((0.05, 90, 0.02, CYAN),
                                       (0.012, 230, 0.003, CYAN),
                                       (0.0045, 255, 0.0, CYAN_CORE)):
        _tint(img, color,
                  _beam_mask(N, px, by, x0, x1, height * U, alpha,
                             blur * U))

    # Viewfinder brackets: a rounded square outline kept only near its
    # corners, with round caps.
    h, r, t, arm = (BRACKET_HALF * U, BRACKET_R * U, BRACKET_T * U,
                    BRACKET_ARM * U)
    ring = Image.new('L', (N, N), 0)
    rd = ImageDraw.Draw(ring)
    rd.rounded_rectangle((c - h, c - h, c + h, c + h), radius=r, fill=255)
    rd.rounded_rectangle((c - h + t, c - h + t, c + h - t, c + h - t),
                         radius=max(0, r - t), fill=0)
    keep = Image.new('L', (N, N), 0)
    kd = ImageDraw.Draw(keep)
    caps = Image.new('L', (N, N), 0)
    cd = ImageDraw.Draw(caps)
    for sx in (-1, 1):
        for sy in (-1, 1):
            xa, ya = c + sx * h, c + sy * h
            reach = arm - t / 2
            kd.rectangle((min(xa, xa - sx * reach), min(ya, ya - sy * t),
                          max(xa, xa - sx * reach), max(ya, ya - sy * t)),
                         fill=255)
            kd.rectangle((min(xa, xa - sx * t), min(ya, ya - sy * reach),
                          max(xa, xa - sx * t), max(ya, ya - sy * reach)),
                         fill=255)
            kd.rectangle((min(xa, xa - sx * r), min(ya, ya - sy * r),
                          max(xa, xa - sx * r), max(ya, ya - sy * r)),
                         fill=255)
            for ex, ey in ((xa - sx * reach, ya - sy * t / 2),
                           (xa - sx * t / 2, ya - sy * reach)):
                cd.ellipse((ex - t / 2, ey - t / 2, ex + t / 2, ey + t / 2),
                           fill=255)
    brackets = ImageChops.lighter(ImageChops.multiply(ring, keep), caps)
    halo = brackets.filter(ImageFilter.GaussianBlur(0.018 * U))
    _tint(img, CYAN, halo.point(lambda v: v * 150 // 255))
    _tint(img, BRACKET, brackets)

    return img.resize((round(unit),) * 2, Image.LANCZOS)


def emblem_radius():
    """Farthest emblem point from the center (bracket arc), in units."""
    return (BRACKET_HALF - BRACKET_R) * math.sqrt(2) + BRACKET_R


# ------------------------------------------------------------- background --

def background(w, h, center=(0.5, 0.5), scale=1.0):
    """Navy-indigo radial gradient (#1E1B4B center -> #0B1120 edge).
    [scale] shrinks the pattern (the adaptive background is a 108 dp layer
    whose visible 72 dp must match the master icon)."""
    side = max(w, h)
    radius = 0.78 * side * scale
    ramp = Image.radial_gradient('L').resize(
        (max(2, round(2 * radius)),) * 2, Image.BICUBIC)
    mask = Image.new('L', (w, h), 255)
    mask.paste(ramp, (round(center[0] * w - radius),
                      round(center[1] * h - radius)))
    return Image.composite(Image.new('RGBA', (w, h), BG_EDGE + (255,)),
                           Image.new('RGBA', (w, h), BG_CENTER + (255,)),
                           mask)


def draw_glow(canvas, cx, cy, unit, strength=1.0):
    """Soft indigo glow behind an emblem of [unit] centered at (cx, cy)."""
    w, h = canvas.size
    k = 4  # blur on a quarter-size canvas, then upscale (smooth and fast)
    small = Image.new('L', (max(1, w // k), max(1, h // k)), 0)
    d = ImageDraw.Draw(small)
    for rad, alpha in ((0.40, 60), (0.27, 55)):
        rr = unit * rad / k
        d.ellipse((cx / k - rr, cy / k - rr, cx / k + rr, cy / k + rr),
                  fill=round(alpha * strength))
    small = small.filter(ImageFilter.GaussianBlur(unit * 0.13 / k))
    canvas.paste(GLOW + (255,), (0, 0),
                 small.resize((w, h), Image.BICUBIC))


def draw_emblem(canvas, cx, cy, unit, glow=True):
    """Composites the icon emblem (cube in viewfinder brackets with a scan
    beam), [unit] px wide, centered at (cx, cy) on an RGBA [canvas]."""
    if glow:
        draw_glow(canvas, cx, cy, unit)
    sprite = emblem_sprite(unit)
    n = sprite.size[0]
    _composite_clip(canvas, sprite, round(cx - n / 2), round(cy - n / 2))
    return canvas


def _composite_clip(canvas, layer, x, y):
    """alpha_composite that tolerates a layer hanging off the canvas."""
    w, h = canvas.size
    lx0, ly0 = max(0, -x), max(0, -y)
    lx1 = min(layer.size[0], w - x)
    ly1 = min(layer.size[1], h - y)
    if lx1 <= lx0 or ly1 <= ly0:
        return
    canvas.alpha_composite(layer.crop((lx0, ly0, lx1, ly1)),
                           (x + lx0, y + ly0))


# ------------------------------------------------------------------ icons --

def master(size=1024):
    img = background(size, size)
    return draw_emblem(img, size / 2, size / 2, size)


def adaptive_foreground(size=1024):
    """Transparent layer; the 16% inset makes it the 72 dp visible area,
    so the emblem uses the same geometry as the master."""
    img = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    return draw_emblem(img, size / 2, size / 2, size, glow=False)


def adaptive_background(size=1024):
    """The full 108 dp layer: the master's gradient and glow, scaled so its
    central 68% (the visible area) matches the master."""
    img = background(size, size, scale=ADAPTIVE_VISIBLE)
    draw_glow(img, size / 2, size / 2, size * ADAPTIVE_VISIBLE)
    return img


def circle_masked(img):
    n = img.size[0]
    big = Image.new('L', (n * SS, n * SS), 0)
    ImageDraw.Draw(big).ellipse((0, 0, n * SS - 1, n * SS - 1), fill=255)
    out = img.convert('RGBA')
    out.putalpha(big.resize((n, n), Image.LANCZOS))
    return out


def adaptive_preview(fg, bg, size, mask='circle'):
    """What a launcher shows: background + inset foreground, cropped to the
    72 dp visible area and masked."""
    full = bg.resize((size, size), Image.LANCZOS)
    inner = round(size * ADAPTIVE_VISIBLE)
    full.alpha_composite(fg.resize((inner, inner), Image.LANCZOS),
                         ((size - inner) // 2, (size - inner) // 2))
    vis = round(size * 72 / 108)
    off = (size - vis) // 2
    view = full.crop((off, off, off + vis, off + vis))
    m = Image.new('L', (vis * SS, vis * SS), 0)
    d = ImageDraw.Draw(m)
    if mask == 'circle':
        d.ellipse((0, 0, vis * SS - 1, vis * SS - 1), fill=255)
    else:  # squircle-ish rounded square
        d.rounded_rectangle((0, 0, vis * SS - 1, vis * SS - 1),
                            radius=vis * SS * 0.3, fill=255)
    view.putalpha(m.resize((vis, vis), Image.LANCZOS))
    return view


# ----------------------------------------------------------------- writer --

DENSITIES = {'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}
RES = os.path.join(ROOT, 'android', 'app', 'src', 'main', 'res')
IOS = os.path.join(ROOT, 'ios', 'Runner', 'Assets.xcassets',
                   'AppIcon.appiconset')


def _save(img, *parts, mode='RGB'):
    path = os.path.join(ROOT, *parts)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.convert(mode).save(path, optimize=True)
    return path


def _resize(img, n):
    return img.resize((n, n), Image.LANCZOS)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--preview', help='also write inspection previews here')
    args = ap.parse_args()

    check_pieces()
    assert emblem_radius() <= EMBLEM_RADIUS < SAFE_RADIUS, emblem_radius()
    shares = face_shares()
    print('face shares: ' + ', '.join(f'{k} {v:.0%}' for k, v in
                                      shares.items()))
    icon = master(1024)
    fg = adaptive_foreground(1024)
    bg = adaptive_background(1024)
    written = [
        _save(icon, 'assets', 'icon', 'app_icon.png'),
        _save(fg, 'assets', 'icon', 'app_icon_foreground.png', mode='RGBA'),
        _save(bg, 'assets', 'icon', 'app_icon_background.png'),
        _save(_resize(icon, 512), 'store_assets', 'PLAY_ICON_512.png'),
    ]

    # Android: legacy square + round icons (API 24-25) and adaptive layers.
    round_icon = circle_masked(icon)
    for dens, k in DENSITIES.items():
        legacy, layer = round(48 * k), round(108 * k)
        written += [
            _save(_resize(icon, legacy), RES, f'mipmap-{dens}',
                  'ic_launcher.png'),
            _save(_resize(round_icon, legacy), RES, f'mipmap-{dens}',
                  'ic_launcher_round.png', mode='RGBA'),
            _save(_resize(fg, layer), RES, f'drawable-{dens}',
                  'ic_launcher_foreground.png', mode='RGBA'),
            _save(_resize(bg, layer), RES, f'drawable-{dens}',
                  'ic_launcher_background.png'),
        ]

    # iOS app icon set (opaque, as App Store Connect requires).
    with open(os.path.join(IOS, 'Contents.json'), encoding='utf-8') as f:
        images = json.load(f)['images']
    for entry in images:
        if 'filename' not in entry:
            continue
        pts = float(entry['size'].split('x')[0])
        px = round(pts * float(entry['scale'].rstrip('x')))
        written.append(_save(_resize(icon, px), IOS, entry['filename']))

    # Windows runner icon.
    ico = os.path.join(ROOT, 'windows', 'runner', 'resources', 'app_icon.ico')
    _resize(icon, 256).save(ico, sizes=[(16, 16), (24, 24), (32, 32),
                                        (48, 48), (64, 64), (128, 128),
                                        (256, 256)])
    written.append(ico)

    # Landing page: favicon, Apple touch icon, structured-data logo.
    fav = os.path.join(ROOT, 'docs', 'favicon.ico')
    _resize(icon, 64).save(fav, sizes=[(16, 16), (32, 32), (48, 48)])
    written.append(fav)
    for n in (32, 180, 192, 512):
        written.append(_save(_resize(icon, n), 'docs', 'img',
                             f'icon-{n}.png'))

    if args.preview:
        os.makedirs(args.preview, exist_ok=True)
        _resize(icon, 512).save(os.path.join(args.preview, 'icon_512.png'))
        board = Image.new('RGBA', (3 * 380 + 40, 420), (236, 239, 244, 255))
        for i, m in enumerate(('circle', 'squircle')):
            board.alpha_composite(adaptive_preview(fg, bg, 540, m),
                                  (20 + i * 380, 30))
        # Third tile: visible area with the 66 dp safe circle outlined.
        full = adaptive_preview(fg, bg, 540, 'squircle')
        d = ImageDraw.Draw(full)
        vis = full.size[0]
        rr = vis * SAFE_RADIUS
        d.ellipse((vis / 2 - rr, vis / 2 - rr, vis / 2 + rr, vis / 2 + rr),
                  outline=(250, 204, 21, 255), width=2)
        board.alpha_composite(full, (20 + 2 * 380, 30))
        board.save(os.path.join(args.preview, 'adaptive_masks.png'))
        for n in (48, 96):
            _resize(round_icon, n).save(
                os.path.join(args.preview, f'round_{n}.png'))

    print(f'wrote {len(written)} icon files')


if __name__ == '__main__':
    main()
