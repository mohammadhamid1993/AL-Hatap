"""Makes every icon and in-app logo from design/logo.

Usage: python3 tool/make_icons.py   (needs Pillow)
"""
import json
from pathlib import Path

from PIL import Image, ImageFilter, ImageOps

root = Path(__file__).resolve().parent.parent
emblem = Image.open(root / 'design/logo/emblem.png')
full = Image.open(root / 'design/logo/full.png')
# The panel is red so that both apps can be told apart on one device.
colours = {'customer': '#0B1A2D', 'admin': '#7A0A0A'}


def scaled(image, height):
    width = round(image.width * height / image.height)
    return image.resize((width, height), Image.LANCZOS)


def centred(size, share, background=None):
    """The emblem at `share` of the height of a square."""
    canvas = Image.new('RGBA', (size, size), background or (0, 0, 0, 0))
    picture = scaled(emblem, round(size * share))
    canvas.alpha_composite(
        picture, ((size - picture.width) // 2, (size - picture.height) // 2))
    return canvas


def save(image, path, opaque=False):
    path.parent.mkdir(parents=True, exist_ok=True)
    (image.convert('RGB') if opaque else image).save(path, optimize=True)


# Only the letters, in white: Android shows nothing but the shape.
r, g, _, alpha = emblem.split()
gold = Image.eval(g, lambda v: 255 if v > 95 else 0)
# Without the rim, where bits of the gear remain.
inside = ImageOps.expand(alpha, 12).filter(ImageFilter.MinFilter(23)).crop(
    (12, 12, 12 + alpha.width, 12 + alpha.height))
gold = Image.composite(gold, Image.new('L', gold.size), inside)
gold = gold.filter(ImageFilter.MedianFilter(5)).filter(ImageFilter.GaussianBlur(1))
letters = Image.new('RGBA', emblem.size, (255, 255, 255, 0))
letters.putalpha(gold)
letters = letters.crop(gold.point(lambda v: 255 if v > 40 else 0).getbbox())


def white(size):
    canvas = Image.new('RGBA', (size, size), (255, 255, 255, 0))
    picture = scaled(letters, size)
    canvas.paste(picture, ((size - picture.width) // 2, 0))
    return canvas


densities = {'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}

for app, colour in colours.items():
    base = root / f'apps/{app}_app'
    web = base / 'web'
    save(centred(48, 1), web / 'favicon.png')
    # The start page: as large as in the icon that Android shows before it.
    centred(320, 1).save(web / 'icons/emblem.webp', quality=82, method=6)
    for size in (192, 512):
        save(centred(size, .84, colour), web / f'icons/Icon-{size}.png', True)
        # Launchers may cut everything outside the middle 80 %.
        save(centred(size, .68, colour), web / f'icons/Icon-maskable-{size}.png', True)

    res = base / 'android/app/src/main/res'
    for name, scale in densities.items():
        save(centred(round(48 * scale), .84, colour),
             res / f'mipmap-{name}/ic_launcher.png', True)
        # Adaptive: 108 units, of which only the middle 66 are always visible.
        save(centred(round(108 * scale), .55),
             res / f'mipmap-{name}/ic_launcher_foreground.png')
        save(centred(round(160 * scale), 1), res / f'drawable-{name}/splash_emblem.png')
        if app == 'customer':
            save(white(round(24 * scale)), res / f'drawable-{name}/ic_stat_onesignal_default.png')
    (res / 'mipmap-anydpi-v26').mkdir(exist_ok=True)
    (res / 'mipmap-anydpi-v26/ic_launcher.xml').write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        '    <background android:drawable="@color/icon_background" />\n'
        '    <foreground android:drawable="@mipmap/ic_launcher_foreground" />\n'
        '</adaptive-icon>\n')

    assets = base / 'ios/Runner/Assets.xcassets'
    for entry in json.loads(
            (assets / 'AppIcon.appiconset/Contents.json').read_text())['images']:
        size = round(float(entry['size'].split('x')[0]) * int(entry['scale'][0]))
        save(centred(size, .8, colour), assets / 'AppIcon.appiconset' / entry['filename'], True)
    for scale, suffix in ((1, ''), (2, '@2x'), (3, '@3x')):
        save(centred(160 * scale, 1), assets / f'LaunchImage.imageset/LaunchImage{suffix}.png')

images = root / 'packages/design_system/lib/images'
images.mkdir(exist_ok=True)
scaled(full, 540).save(images / 'logo.webp', quality=90, method=6)
scaled(emblem, 240).save(images / 'emblem.webp', quality=90, method=6)
save(white(96), root / 'apps/customer_app/web/icons/badge.png')
