"""Shared CubeMentor brand art: the deep navy background with a soft
indigo glow and the brand accents, used by tool/generate_feature_graphic.py
and store_assets/frame_screenshots.py. The app icon and its cube are drawn
by store_assets/generate_icon.py.
"""
from PIL import Image, ImageDraw, ImageFilter

BG_TOP = (14, 20, 40)
BG_BOTTOM = (4, 6, 12)
ACCENT = (110, 139, 255)   # app accent (indigo)
SCAN = (62, 230, 176)      # app accentSecondary (mint) - the scanner color


def lerp(a, b, t):
    return tuple(round(x + (y - x) * t) for x, y in zip(a, b))


def vertical_gradient(w, h, top, bottom):
    col = Image.new('RGB', (1, h))
    for y in range(h):
        col.putpixel((0, y), lerp(top, bottom, y / max(1, h - 1)))
    return col.resize((w, h))


def background(w, h, glow_center=(0.5, 0.46), glow_radius=0.36):
    """Deep navy gradient with a soft indigo glow behind the cube."""
    img = vertical_gradient(w, h, BG_TOP, BG_BOTTOM)
    glow = Image.new('L', (w, h), 0)
    r = min(w, h) * glow_radius
    cx, cy = w * glow_center[0], h * glow_center[1]
    ImageDraw.Draw(glow).ellipse([cx - r, cy - r, cx + r, cy + r], fill=120)
    glow = glow.filter(ImageFilter.GaussianBlur(r * 0.45))
    img.paste(Image.new('RGB', (w, h), ACCENT), (0, 0), glow)
    return img.convert('RGBA')
