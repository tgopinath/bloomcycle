"""Draws BloomCycle's original icon (open cycle ring + five petals) and writes Android/iOS/store sizes.
Run: python3 tool/make_icons.py"""
import math, os, json
from PIL import Image, ImageDraw, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CORAL = (232, 92, 104); CORAL_DEEP = (200, 65, 77); PETAL = (154, 79, 201); PETAL_LIGHT = (205, 150, 236)
TOP = (250, 236, 252); BOTTOM = (255, 226, 232); INK = (30, 42, 69)

def gradient(size, top, bottom):
    img = Image.new('RGB', (size, size), top)
    d = ImageDraw.Draw(img)
    for y in range(size):
        t = y / (size - 1)
        d.line([(0, y), (size, y)], fill=tuple(int(top[i] + (bottom[i] - top[i]) * t) for i in range(3)))
    return img

def mark(size, scale=1.0, bg=None):
    S = size * 4
    img = Image.new('RGBA', (S, S), (0, 0, 0, 0)) if bg is None else bg.resize((S, S)).convert('RGBA')
    d = ImageDraw.Draw(img)
    c = S / 2; r = S * 0.34 * scale; w = int(S * 0.055 * scale)
    box = [c - r, c - r, c + r, c + r]
    # Open ring with a gap at the top-right: the "cycle".
    d.arc(box, start=-60, end=250, fill=CORAL, width=w)
    for cap in (-60, 250):
        a = math.radians(cap)
        x, y = c + (r - w / 2) * math.cos(a), c + (r - w / 2) * math.sin(a)
        d.ellipse([x - w / 2, y - w / 2, x + w / 2, y + w / 2], fill=CORAL)
    # Five petals.
    pl = S * 0.20 * scale; pw = S * 0.105 * scale
    for i in range(5):
        ang = -90 + i * 72
        petal = Image.new('RGBA', (S, S), (0, 0, 0, 0))
        pd = ImageDraw.Draw(petal)
        col = PETAL if i % 2 == 0 else PETAL_LIGHT
        pd.ellipse([c - pw / 2, c - pl * 1.12, c + pw / 2, c - pl * 0.12], fill=col + (235,))
        petal = petal.rotate(-ang - 90, center=(c, c), resample=Image.BICUBIC)
        img = Image.alpha_composite(img, petal)
    d = ImageDraw.Draw(img)
    cr = S * 0.045 * scale
    d.ellipse([c - cr, c - cr, c + cr, c + cr], fill=CORAL_DEEP)
    return img.resize((size, size), Image.LANCZOS)

def save(img, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path)

master = mark(1024, 1.0, gradient(1024, TOP, BOTTOM)).convert('RGB')
save(master, f'{ROOT}/assets/icons/app_icon_1024.png')

# Android legacy launcher icons (rounded square) + adaptive foreground
dens = {'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}
for name, f in dens.items():
    s = int(48 * f)
    icon = master.resize((s, s), Image.LANCZOS).convert('RGBA')
    m = Image.new('L', (s * 4, s * 4), 0); ImageDraw.Draw(m).rounded_rectangle([0, 0, s * 4, s * 4], radius=s * 4 * 0.22, fill=255)
    icon.putalpha(m.resize((s, s), Image.LANCZOS))
    save(icon, f'{ROOT}/android/app/src/main/res/mipmap-{name}/ic_launcher.png')
    fg = mark(int(108 * f), 0.62)
    save(fg, f'{ROOT}/android/app/src/main/res/mipmap-{name}/ic_launcher_foreground.png')
    mono = fg.copy(); px = mono.load()
    for x in range(mono.width):
        for y in range(mono.height):
            a = px[x, y][3]; px[x, y] = (255, 255, 255, a)
    save(mono, f'{ROOT}/android/app/src/main/res/mipmap-{name}/ic_launcher_monochrome.png')

# iOS AppIcon set
ios_dir = f'{ROOT}/ios/Runner/Assets.xcassets/AppIcon.appiconset'
contents = json.load(open(f'{ios_dir}/Contents.json'))
for im in contents['images']:
    if 'filename' not in im: continue
    pts = float(im['size'].split('x')[0]); sc = int(im['scale'].replace('x', ''))
    px_ = int(round(pts * sc))
    save(master.resize((px_, px_), Image.LANCZOS), f"{ios_dir}/{im['filename']}")

# Splash mark and store graphics
save(mark(512, 0.9), f'{ROOT}/assets/icons/splash_mark.png')
fg = Image.new('RGB', (1024, 500)); bg = gradient(1024, TOP, BOTTOM).resize((1024, 500))
fg.paste(bg)
m = mark(360, 1.0); fg.paste(m, (90, 70), m)
d = ImageDraw.Draw(fg)
try:
    from PIL import ImageFont
    font = ImageFont.truetype(f"{ROOT}/assets/fonts/Nunito.ttf", 80)
    font.set_variation_by_axes([850])
    small = ImageFont.truetype(f'{ROOT}/assets/fonts/Nunito.ttf', 38); small.set_variation_by_axes([600])
    d.text((490, 180), 'BloomCycle', fill=INK, font=font)
    d.text((494, 285), 'Bloom at your own rhythm.', fill=(94, 104, 128), font=small)
except Exception as e:
    print('font', e)
save(fg, f'{ROOT}/docs/store/feature_graphic_1024x500.png')
print('icons done')
