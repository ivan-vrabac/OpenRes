"""Android launcher icons from the Apple app icon (owner 2026-11-15: "it should be like apple").
Run from app/: python ../tools/android_icons.py"""
import math
from PIL import Image, ImageDraw, ImageFilter

SRC = 'ios/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_1024.png'
RES = 'android/app/src/main/res'
apple = Image.open(SRC).convert('RGB')
W = apple.size[0]
mid, corner = apple.getpixel((W // 2, 6)), apple.getpixel((6, 6))       # the gradient at the edge and in the corner
r_mid, r_corner = W / 2, W / 2 * math.sqrt(2)

def beyond(r):
    """The background's colour past the picture's edge: the same gradient carried on."""
    t = max(0.0, min(1.0, (r - r_mid) / (r_corner - r_mid)))
    return tuple(round(mid[i] + (corner[i] - mid[i]) * t) for i in range(3))

def adaptive_background(px):
    """108 dp layer: the Apple icon in the middle two thirds (what every launcher mask shows), the gradient
    carried on around it (the part a mask or the parallax can reveal)."""
    inner = round(px * 72 / 108)
    scale = W / inner
    img = Image.new('RGB', (px, px))
    c = (px - 1) / 2
    for y in range(px):
        for x in range(px):
            img.putpixel((x, y), beyond(math.hypot(x - c, y - c) * scale))
    off = (px - inner) // 2
    # feathered at its edge, so the picture runs into the carried-on gradient without a line
    feather = max(2, round(inner * 0.06))
    mask = Image.new('L', (inner, inner), 0)
    ImageDraw.Draw(mask).rectangle((feather, feather, inner - 1 - feather, inner - 1 - feather), fill=255)
    mask = mask.filter(ImageFilter.GaussianBlur(feather / 2))
    img.paste(apple.resize((inner, inner), Image.LANCZOS), (off, off), mask)
    return img

def masked(px, shape):
    big = px * 4
    mask = Image.new('L', (big, big), 0)
    d = ImageDraw.Draw(mask)
    if shape == 'round':
        d.ellipse((0, 0, big - 1, big - 1), fill=255)
    else:
        d.rounded_rectangle((0, 0, big - 1, big - 1), radius=round(big * 0.2), fill=255)
    out = apple.resize((px, px), Image.LANCZOS).convert('RGBA')
    out.putalpha(mask.resize((px, px), Image.LANCZOS))
    return out

for name, legacy, layer in [('mdpi', 48, 108), ('hdpi', 72, 162), ('xhdpi', 96, 216), ('xxhdpi', 144, 324), ('xxxhdpi', 192, 432)]:
    d = f'{RES}/mipmap-{name}'
    adaptive_background(layer).save(f'{d}/ic_launcher_bg.png')
    masked(legacy, 'square').save(f'{d}/ic_launcher.png')
    masked(legacy, 'round').save(f'{d}/ic_launcher_round.png')
    print(name, 'ok')
