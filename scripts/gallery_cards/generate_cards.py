#!/usr/bin/env python3
"""Draws the Islamic Gallery greeting cards (10 per occasion) into
assets/images/gallery/ and rewrites assets/json/gallery_mock.json.

Run from the project root:  python3 scripts/gallery_cards/generate_cards.py
Needs Pillow, arabic_reshaper and python-bidi. Fonts: the bundled Amiri (OFL).
"""
import json
import math
import os
import random
from datetime import datetime, timedelta

import arabic_reshaper
from bidi.algorithm import get_display
from PIL import Image, ImageDraw, ImageFilter, ImageFont

W, H = 1080, 1350
SS = 2  # supersampling for smooth edges
OUT = 'assets/images/gallery'
FONT_AR = 'assets/google_fonts/Amiri-Bold.ttf'
FONT_LAT = 'assets/google_fonts/Amiri-Regular.ttf'
FONT_LAT_B = 'assets/google_fonts/Amiri-Bold.ttf'
FONT_SANS = 'assets/google_fonts/PlusJakartaSans-Regular.ttf'


def hexc(h, a=255):
    h = h.lstrip('#')
    return tuple(int(h[i:i + 2], 16) for i in (0, 2, 4)) + (a,)


# --------------------------------------------------------------- palettes
# (top, bottom, gold, ink-for-shapes, glow)
PALETTES = {
    'ramadan': [
        ('0B2A4A', '06121F', 'E9C46A', '041019', 'FFD98A'),
        ('0E3B2E', '061A14', 'E2C275', '03110C', 'FFE3A0'),
        ('2B1747', '0F0820', 'F0C987', '0A0515', 'FFD9A8'),
        ('123C5A', '0A1D2E', 'F4D58D', '06121C', 'FFE6A8'),
        ('3A1F12', '140A05', 'EBC27A', '0C0603', 'FFCF85'),
    ],
    'jumma': [
        ('0F4C45', '06221F', 'E6CC8A', '041513', 'FFF0C2'),
        ('F4EBDC', 'E3D3B8', 'A67C2E', '6B4E1D', 'FFFFFF'),
        ('1D2B53', '0B1128', 'D9B66B', '070B1A', 'FFE7AE'),
        ('3D0F2B', '170612', 'E8C07D', '0E030B', 'FFD7A6'),
        ('E7F0EA', 'C9DBD0', '2F6B57', '1F4A3C', 'FFFFFF'),
    ],
    'hajj': [
        ('F3E3C3', 'D9B98A', '7A5418', '1A1410', 'FFF6E0'),
        ('1B2A3A', '0B121A', 'E3C27D', '050709', 'FFE2A6'),
        ('C98F55', '6E3F1E', 'FBE3B0', '1C120B', 'FFE9C2'),
        ('0E3A35', '061B18', 'E6C988', '040E0C', 'FFEBB8'),
        ('2C2A4A', '12111F', 'EDCF92', '08070F', 'FFE3B0'),
    ],
    'eid_al_adha': [
        ('4A1D3F', '1E0A19', 'F2CC8F', '120511', 'FFDDB0'),
        ('0D3B4F', '061B25', 'F1D394', '040F15', 'FFE9B5'),
        ('FBF3E4', 'EBDDC2', 'B0832F', '7A5A20', 'FFFFFF'),
        ('1F3D2B', '0B1A12', 'E9CB86', '06100A', 'FFE7AA'),
        ('5A1E1E', '230A0A', 'F3CD8E', '160606', 'FFD9A8'),
    ],
    'eid_al_fitr': [
        ('0F4C5C', '06222A', 'FFE29A', '041419', 'FFF0C4'),
        ('3B1F5C', '160A26', 'F6D38F', '0C0517', 'FFE0B0'),
        ('FDF6EC', 'F0E1C9', 'B8862B', '7D5A1A', 'FFFFFF'),
        ('0B3D2E', '051B14', 'F0D08A', '031009', 'FFEAB0'),
        ('1C1C3C', '0A0A1A', 'F7D99A', '05050D', 'FFE6B8'),
    ],
    'quotes': [
        ('0D2B26', '06150F', 'E7C983', '030B08', 'FFEBB8'),
        ('F6EFE3', 'E6D8C0', '8A6424', '5E4418', 'FFFFFF'),
        ('1A2440', '0A0F1F', 'E5C88E', '05070F', 'FFE8B8'),
        ('2E1A2E', '120A12', 'EDC98D', '0A050A', 'FFDDB0'),
        ('EEF2EC', 'D3DED4', '35674F', '22473A', 'FFFFFF'),
    ],
}

TEXTS = {
    'ramadan': [
        ('رمضان كريم', 'Ramadan Kareem', 'Wishing you a blessed month'),
        ('رمضان مبارك', 'Ramadan Mubarak', 'May this month bring you peace'),
    ],
    'jumma': [
        ('جمعة مباركة', "Jumu'ah Mubarak", 'May your Friday be blessed'),
        ('جمعة طيبة', "Blessed Jumu'ah", 'Remember Allah, and He will remember you'),
    ],
    'hajj': [
        ('حج مبرور', 'Hajj Mabrur', 'May Allah accept your pilgrimage'),
        ('لبيك اللهم لبيك', 'Labbayk Allahumma Labbayk', 'Here I am, O Allah, here I am'),
        ('حج مبرور وذنب مغفور', 'Hajj Mabrur', 'An accepted Hajj and forgiven sins'),
    ],
    'eid_al_adha': [
        ('عيد أضحى مبارك', 'Eid al-Adha Mubarak', 'Taqabbal Allahu minna wa minkum'),
        ('عيد مبارك', 'Eid Mubarak', 'Wishing you and your family a joyful Eid'),
        ('كل عام وأنتم بخير', 'Eid al-Adha Mubarak', 'May every year find you well'),
    ],
    'eid_al_fitr': [
        ('عيد فطر مبارك', 'Eid al-Fitr Mubarak', 'Taqabbal Allahu minna wa minkum'),
        ('عيد مبارك', 'Eid Mubarak', 'May your Eid be filled with joy'),
        ('تقبل الله منا ومنكم', 'Eid Mubarak', 'May Allah accept from us and from you'),
    ],
    # Quran and hadith: (Arabic, meaning, source). Kept short and well known.
    'quotes': [
        ('فإن مع العسر يسرا', 'For indeed, with hardship comes ease.', 'Quran 94:5'),
        ('فاذكروني أذكركم', 'So remember Me; I will remember you.', 'Quran 2:152'),
        ('ألا بذكر الله تطمئن القلوب', 'Verily, in the remembrance of Allah do hearts find rest.', 'Quran 13:28'),
        ('إن الله مع الصابرين', 'Indeed, Allah is with the patient.', 'Quran 2:153'),
        ('لا تحزن إن الله معنا', 'Do not grieve; indeed Allah is with us.', 'Quran 9:40'),
        ('ادعوني أستجب لكم', 'Call upon Me; I will respond to you.', 'Quran 40:60'),
        ('وهو معكم أين ما كنتم', 'And He is with you wherever you are.', 'Quran 57:4'),
        ('حسبنا الله ونعم الوكيل', 'Allah is sufficient for us, and He is the best disposer of affairs.', 'Quran 3:173'),
        ('رب اشرح لي صدري', 'My Lord, expand for me my chest.', 'Quran 20:25'),
        ('الكلمة الطيبة صدقة', 'A good word is charity.', 'Sahih al-Bukhari & Muslim'),
    ],
}

NAMES = {
    'ramadan': 'Ramadan',
    'jumma': 'Jumma',
    'hajj': 'Hajj',
    'eid_al_adha': 'Eid Al Adha',
    'eid_al_fitr': 'Eid Al Fitr',
    'quotes': 'Quotes',
}


# ---------------------------------------------------------------- helpers
def ar(text):
    return get_display(arabic_reshaper.reshape(text))


def font(path, size):
    return ImageFont.truetype(path, int(size * SS))


def S(v):
    return int(v * SS)


def gradient(top, bottom, w, h):
    base = Image.new('RGBA', (w, h), top)
    lower = Image.new('RGBA', (w, h), bottom)
    mask = Image.linear_gradient('L').resize((w, h))
    return Image.composite(lower, base, mask)


def radial_glow(w, h, cx, cy, r, color, strength=1.0):
    layer = Image.new('RGBA', (w, h), color[:3] + (0,))
    g = Image.radial_gradient('L').resize((S(r * 2), S(r * 2)))
    # 0 at the centre, 179 at the edge midpoints: fade to nothing by then,
    # with an ease so no ring or box edge shows.
    g = g.point(lambda v: int(255 * strength * max(0.0, 1 - v / 179) ** 2))
    alpha = Image.new('L', (w, h), 0)
    alpha.paste(g, (S(cx - r), S(cy - r)))
    layer.putalpha(alpha)
    return layer


def is_light(p):
    r, g, b, _ = hexc(p[0])
    return (r * 299 + g * 587 + b * 114) / 1000 > 150


def star_points(cx, cy, r_out, r_in, n, rot=-math.pi / 2):
    pts = []
    for i in range(n * 2):
        r = r_out if i % 2 == 0 else r_in
        a = rot + i * math.pi / n
        pts.append((cx + r * math.cos(a), cy + r * math.sin(a)))
    return pts


def sp(pts):
    return [(S(x), S(y)) for x, y in pts]


# ---------------------------------------------------------------- motifs
def pattern(img, color, alpha, cell=120, offset=0):
    """Tiling of eight-pointed stars (Rub el Hizb) as fine lines."""
    layer = Image.new('RGBA', img.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    c = color[:3] + (alpha,)
    for gy in range(-1, H // cell + 2):
        for gx in range(-1, W // cell + 2):
            cx = gx * cell + (cell / 2 if gy % 2 else 0) + offset
            cy = gy * cell * 0.87
            r = cell * 0.36
            for rot in (0, math.pi / 4):
                sq = [(cx + r * math.cos(rot + k * math.pi / 2),
                       cy + r * math.sin(rot + k * math.pi / 2)) for k in range(4)]
                d.polygon(sp(sq), outline=c, width=S(1.6))
            d.ellipse([S(cx - r * .32), S(cy - r * .32), S(cx + r * .32), S(cy + r * .32)],
                      outline=c, width=S(1.4))
    img.alpha_composite(layer)


def crescent(img, cx, cy, r, color, glow=None, angle=-35):
    if glow:
        img.alpha_composite(radial_glow(img.width, img.height, cx, cy, r * 2.6, hexc(glow), .55))
    m = Image.new('L', img.size, 0)
    d = ImageDraw.Draw(m)
    d.ellipse([S(cx - r), S(cy - r), S(cx + r), S(cy + r)], fill=255)
    a = math.radians(angle)
    ox, oy = cx + r * .42 * math.cos(a), cy + r * .42 * math.sin(a)
    d.ellipse([S(ox - r * .86), S(oy - r * .86), S(ox + r * .86), S(oy + r * .86)], fill=0)
    layer = Image.new('RGBA', img.size, color)
    layer.putalpha(m)
    img.alpha_composite(layer)


def sparkle(d, cx, cy, r, color):
    d.polygon(sp(star_points(cx, cy, r, r * .22, 4)), fill=color)


def stars(img, rng, color, area, count=26, max_r=9):
    d = ImageDraw.Draw(img)
    x0, y0, x1, y1 = area
    for _ in range(count):
        x, y = rng.uniform(x0, x1), rng.uniform(y0, y1)
        r = rng.uniform(2, max_r)
        if r > 5:
            sparkle(d, x, y, r, color[:3] + (rng.randint(170, 255),))
        else:
            d.ellipse([S(x - r / 2), S(y - r / 2), S(x + r / 2), S(y + r / 2)],
                      fill=color[:3] + (rng.randint(120, 230),))


def lantern(img, x, top, length, size, gold, glow, body_dark):
    """A hanging fanous: chain, cap, glass body glowing, finial."""
    d = ImageDraw.Draw(img)
    y = top + length
    d.line([S(x), S(top), S(x), S(y)], fill=gold[:3] + (200,), width=S(2))
    img.alpha_composite(radial_glow(img.width, img.height, x, y + size * 1.05, size * 2.1, hexc(glow), .65))
    d = ImageDraw.Draw(img)
    w = size * .62
    d.ellipse([S(x - 7), S(y - 7), S(x + 7), S(y + 7)], outline=gold, width=S(3))
    cap = [(x - w * .35, y + size * .18), (x + w * .35, y + size * .18),
           (x + w * .75, y + size * .42), (x - w * .75, y + size * .42)]
    d.polygon(sp([(x, y + 4), (x + w * .35, y + size * .18), (x - w * .35, y + size * .18)]), fill=gold)
    d.polygon(sp(cap), fill=gold)
    body = [(x - w * .75, y + size * .42), (x + w * .75, y + size * .42),
            (x + w * .55, y + size * 1.55), (x - w * .55, y + size * 1.55)]
    d.polygon(sp(body), fill=hexc(glow, 235), outline=gold, width=S(3))
    # window bars
    for t in (-.33, 0, .33):
        d.line(sp([(x + w * .75 * t * 2, y + size * .42), (x + w * .55 * t * 2, y + size * 1.55)]),
               fill=body_dark[:3] + (140,), width=S(2.2))
    d.line(sp([(x - w * .66, y + size * .98), (x + w * .66, y + size * .98)]),
           fill=body_dark[:3] + (120,), width=S(2))
    base = [(x - w * .62, y + size * 1.55), (x + w * .62, y + size * 1.55),
            (x + w * .3, y + size * 1.78), (x - w * .3, y + size * 1.78)]
    d.polygon(sp(base), fill=gold)
    d.polygon(sp([(x - w * .14, y + size * 1.78), (x + w * .14, y + size * 1.78), (x, y + size * 2.05)]),
              fill=gold)


def dome(d, cx, base_y, w, h, color):
    d.rectangle([S(cx - w / 2), S(base_y - h * .35), S(cx + w / 2), S(base_y + 2)], fill=color)
    d.pieslice([S(cx - w / 2), S(base_y - h * 1.35), S(cx + w / 2), S(base_y + h * .65)],
               180, 360, fill=color)
    d.polygon(sp([(cx - w * .18, base_y - h * .98), (cx + w * .18, base_y - h * .98),
                  (cx, base_y - h * 1.32)]), fill=color)
    d.line([S(cx), S(base_y - h * 1.3), S(cx), S(base_y - h * 1.5)], fill=color, width=S(3))


def minaret(d, cx, base_y, w, h, color):
    d.rectangle([S(cx - w / 2), S(base_y - h), S(cx + w / 2), S(base_y + 2)], fill=color)
    d.rectangle([S(cx - w * .85), S(base_y - h * .72), S(cx + w * .85), S(base_y - h * .68)], fill=color)
    d.rectangle([S(cx - w * .8), S(base_y - h * .98), S(cx + w * .8), S(base_y - h * .94)], fill=color)
    d.pieslice([S(cx - w / 2), S(base_y - h - w * .9), S(cx + w / 2), S(base_y - h + w * .5)],
               180, 360, fill=color)
    d.line([S(cx), S(base_y - h - w * .5), S(cx), S(base_y - h - w * 1.6)], fill=color, width=S(3))


def skyline(img, base_y, color, rng, scale=1.0):
    d = ImageDraw.Draw(img)
    d.rectangle([0, S(base_y), S(W), S(H)], fill=color)
    cx = W / 2
    dome(d, cx, base_y, 300 * scale, 190 * scale, color)
    for side in (-1, 1):
        dome(d, cx + side * 220 * scale, base_y, 150 * scale, 95 * scale, color)
        minaret(d, cx + side * 330 * scale, base_y, 34 * scale, 400 * scale, color)
        dome(d, cx + side * 450 * scale, base_y, 110 * scale, 70 * scale, color)
        minaret(d, cx + side * 520 * scale, base_y, 24 * scale, 250 * scale, color)
    # arched windows lit
    return d


def kaaba(img, cx, base_y, size, gold, black='16130F'):
    d = ImageDraw.Draw(img)
    k = hexc(black)
    side = tuple(max(0, c - 0) for c in hexc('0C0A08'))
    fw, sw, h = size, size * .55, size * 1.02
    sk = size * .22  # perspective rise of the side face
    front = [(cx - fw / 2 - sw / 2, base_y), (cx + fw / 2 - sw / 2, base_y),
             (cx + fw / 2 - sw / 2, base_y - h), (cx - fw / 2 - sw / 2, base_y - h)]
    right = [(cx + fw / 2 - sw / 2, base_y), (cx + fw / 2 + sw / 2, base_y - sk),
             (cx + fw / 2 + sw / 2, base_y - h - sk), (cx + fw / 2 - sw / 2, base_y - h)]
    topf = [(cx - fw / 2 - sw / 2, base_y - h), (cx + fw / 2 - sw / 2, base_y - h),
            (cx + fw / 2 + sw / 2, base_y - h - sk), (cx - fw / 2 + sw / 2, base_y - h - sk)]
    d.polygon(sp(front), fill=k)
    d.polygon(sp(right), fill=side)
    d.polygon(sp(topf), fill=hexc('2A241D'))
    # gold band (hizam)
    by0, by1 = base_y - h * .74, base_y - h * .64
    d.polygon(sp([(front[0][0], by0), (front[1][0], by0), (front[1][0], by1), (front[0][0], by1)]), fill=gold)
    d.polygon(sp([(right[0][0], by0), (right[1][0], by0 - sk), (right[1][0], by1 - sk),
                  (right[0][0], by1)]), fill=tuple(int(c * .8) for c in gold[:3]) + (255,))
    # calligraphy hint on the band
    for i in range(14):
        x = front[0][0] + 10 + i * (fw - 20) / 14
        d.arc([S(x), S(by0 + 4), S(x + 14), S(by1 - 3)], 200, 340, fill=k, width=S(2))
    # door
    dx = front[1][0] - fw * .28
    d.rectangle([S(dx - fw * .1), S(base_y - h * .5), S(dx + fw * .1), S(base_y - h * .12)], fill=gold)
    d.rectangle([S(dx - fw * .07), S(base_y - h * .46), S(dx + fw * .07), S(base_y - h * .16)],
                fill=tuple(int(c * .75) for c in gold[:3]) + (255,))


def arch_path(cx, top, w, h, steps=60):
    """Pointed (ogee-less) arch outline from bottom-left, clockwise."""
    r = w * .8
    pts = [(cx - w / 2, top + h)]
    spring = top + w * .62
    # left arc: centre at (cx - w/2 + r, spring)
    lc = (cx - w / 2 + r, spring)
    a0 = math.pi
    a1 = math.pi + math.acos((r - w / 2) / r)
    for i in range(steps + 1):
        a = a0 + (a1 - a0) * i / steps
        pts.append((lc[0] + r * math.cos(a), lc[1] + r * math.sin(a)))
    rc = (cx + w / 2 - r, spring)
    b0 = 2 * math.pi - math.acos((r - w / 2) / r)
    for i in range(steps + 1):
        a = b0 + (2 * math.pi - b0) * i / steps
        pts.append((rc[0] + r * math.cos(a), rc[1] + r * math.sin(a)))
    pts.append((cx + w / 2, top + h))
    return pts


def frame(img, gold, inset=34, corner=True):
    d = ImageDraw.Draw(img)
    for k, wdt in ((inset, 3), (inset + 14, 1.5)):
        d.rounded_rectangle([S(k), S(k), S(W - k), S(H - k)], radius=S(26), outline=gold, width=S(wdt))
    if corner:
        for cx, cy in ((inset + 7, inset + 7), (W - inset - 7, inset + 7),
                       (inset + 7, H - inset - 7), (W - inset - 7, H - inset - 7)):
            d.polygon(sp(star_points(cx, cy, 22, 9, 8)), fill=gold)


def rosette(img, cx, cy, r, gold, alpha=255):
    d = ImageDraw.Draw(img)
    c = gold[:3] + (alpha,)
    for k in range(3):
        rr = r * (1 - k * .28)
        d.polygon(sp(star_points(cx, cy, rr, rr * .72, 8, rot=k * math.pi / 8)), outline=c, width=S(2.2))
    for i in range(16):
        a = i * math.pi / 8
        d.line(sp([(cx + r * .3 * math.cos(a), cy + r * .3 * math.sin(a)),
                   (cx + r * math.cos(a), cy + r * math.sin(a))]), fill=gold[:3] + (alpha // 3,), width=S(1.2))
    d.ellipse([S(cx - r * .18), S(cy - r * .18), S(cx + r * .18), S(cy + r * .18)], outline=c, width=S(2))


def divider(img, cx, y, half, gold):
    d = ImageDraw.Draw(img)
    d.line([S(cx - half), S(y), S(cx - 22), S(y)], fill=gold, width=S(2))
    d.line([S(cx + 22), S(y), S(cx + half), S(y)], fill=gold, width=S(2))
    d.polygon(sp(star_points(cx, y, 14, 6, 4)), fill=gold)
    for s in (-1, 1):
        d.ellipse([S(cx + s * half - 4), S(y - 4), S(cx + s * half + 4), S(y + 4)], fill=gold)


def fireworks(img, rng, colors, count=4):
    d = ImageDraw.Draw(img)
    for _ in range(count):
        cx, cy = rng.uniform(150, W - 150), rng.uniform(140, 420)
        r = rng.uniform(60, 120)
        col = rng.choice(colors)
        for i in range(18):
            a = i * 2 * math.pi / 18 + rng.uniform(-.05, .05)
            r0, r1 = r * .25, r * rng.uniform(.8, 1)
            d.line(sp([(cx + r0 * math.cos(a), cy + r0 * math.sin(a)),
                       (cx + r1 * math.cos(a), cy + r1 * math.sin(a))]),
                   fill=col[:3] + (200,), width=S(2.2))
            d.ellipse([S(cx + r1 * math.cos(a) - 3), S(cy + r1 * math.sin(a) - 3),
                       S(cx + r1 * math.cos(a) + 3), S(cy + r1 * math.sin(a) + 3)], fill=col)


# ------------------------------------------------------------------ text
def text_block(img, cx, y, arabic, latin, line, gold, light_bg, max_w=860, ar_size=150):
    """Arabic headline, Latin title and a small line, centred from y."""
    d = ImageDraw.Draw(img)
    shaped = ar(arabic)
    size = ar_size
    while True:
        f = font(FONT_AR, size)
        bb = d.textbbox((0, 0), shaped, font=f)
        if bb[2] - bb[0] <= S(max_w) or size < 60:
            break
        size -= 6
    tw, th = bb[2] - bb[0], bb[3] - bb[1]
    # soft shadow / glow
    shadow = Image.new('RGBA', img.size, (0, 0, 0, 0))
    sd = ImageDraw.Draw(shadow)
    sh_col = (255, 255, 255, 120) if light_bg else (0, 0, 0, 170)
    sd.text((S(cx) - tw / 2 - bb[0], S(y) - bb[1] + S(6)), shaped, font=f, fill=sh_col)
    shadow = shadow.filter(ImageFilter.GaussianBlur(S(9)))
    img.alpha_composite(shadow)
    d = ImageDraw.Draw(img)
    d.text((S(cx) - tw / 2 - bb[0], S(y) - bb[1]), shaped, font=f, fill=gold)
    y2 = y + th / SS + 34
    divider(img, cx, y2, 150, gold)
    d = ImageDraw.Draw(img)
    tcol = hexc('2A2117') if light_bg else (255, 248, 235, 255)
    fl = font(FONT_LAT_B, 64)
    if d.textlength(latin, font=fl) > S(max_w):
        fl = font(FONT_LAT_B, 50)
    lines = wrap(d, latin, fl, S(max_w - 40))
    if len(lines) > 1:
        fl = font(FONT_LAT, 50)
        lines = wrap(d, latin, fl, S(max_w - 40))
    ty = S(y2 + 34)
    for ln in lines:
        lb = d.textbbox((0, 0), ln, font=fl)
        d.text((S(cx) - (lb[2] - lb[0]) / 2 - lb[0], ty - fl.getbbox('Ag')[1]), ln, font=fl, fill=tcol)
        ty += int(fl.size * 1.22)
    fs = font(FONT_SANS, 30)
    sb = d.textbbox((0, 0), line, font=fs)
    scol = tcol[:3] + (200,)
    d.text((S(cx) - (sb[2] - sb[0]) / 2 - sb[0], ty + S(14) - sb[1]), line, font=fs, fill=scol)


def wrap(d, text, f, max_w):
    words, lines, cur = text.split(), [], ''
    for w in words:
        t = f'{cur} {w}'.strip()
        if d.textlength(t, font=f) <= max_w or not cur:
            cur = t
        else:
            lines.append(cur)
            cur = w
    return lines + [cur]


# --------------------------------------------------------------- layouts
def layout_skyline(img, cat, p, rng, txt):
    top, bot, gold, ink, glow = p
    stars(img, rng, hexc(glow), (40, 40, W - 40, 620), 40)
    if cat == 'hajj':
        img.alpha_composite(radial_glow(img.width, img.height, W / 2, 980, 420, hexc(glow), .55))
        d = ImageDraw.Draw(img)
        d.rectangle([0, S(1080), S(W), S(H)], fill=hexc(ink))
        kaaba(img, W / 2 + 40, 1090, 260, hexc(gold))
        crescent(img, 900, 150, 52, hexc(gold), glow)
    else:
        crescent(img, 800, 220, 110, hexc(gold), glow)
        # Quotes run to two lines: a lower skyline keeps clear of them.
        skyline(img, 1150, hexc(ink), rng, .72 if cat == 'quotes' else 1.0)
        if cat == 'eid_al_fitr':
            fireworks(img, rng, [hexc(gold), hexc(glow), hexc('F7A8B8')], 3)
    text_block(img, W / 2, {'hajj': 300, 'quotes': 420}.get(cat, 470), *txt, hexc(gold), is_light(p))


def layout_arch(img, cat, p, rng, txt):
    top, bot, gold, ink, glow = p
    pattern(img, hexc(gold), 26, 130)
    aw, atop, ah = 760, 150, 1080
    path = arch_path(W / 2, atop, aw, ah)
    m = Image.new('L', img.size, 0)
    ImageDraw.Draw(m).polygon(sp(path), fill=255)
    inner = gradient(hexc(bot), hexc(top), img.width, img.height)
    inner.alpha_composite(radial_glow(img.width, img.height, W / 2, 470, 420, hexc(glow), .55))
    if cat == 'hajj':
        kaaba(inner, W / 2 + 30, 640, 220, hexc(gold))
    elif cat in ('jumma', 'quotes'):
        rosette(inner, W / 2, 470, 150, hexc(gold))
    else:
        crescent(inner, W / 2 + 10, 450, 110, hexc(gold), None)
        stars(inner, rng, hexc(glow), (W / 2 - 300, 260, W / 2 + 300, 640), 16, 8)
    img.paste(inner, (0, 0), m)
    d = ImageDraw.Draw(img)
    d.line(sp(path), fill=hexc(gold), width=S(6), joint='curve')
    outer = arch_path(W / 2, atop - 22, aw + 44, ah + 22)
    d.line(sp(outer), fill=hexc(gold, 150), width=S(2), joint='curve')
    text_block(img, W / 2, 760, *txt, hexc(gold), is_light((bot,)), max_w=640, ar_size=128)


def layout_lanterns(img, cat, p, rng, txt):
    top, bot, gold, ink, glow = p
    pattern(img, hexc(gold), 18, 110, offset=30)
    for x, length, size in ((170, 60, 92), (330, 210, 70), (W - 330, 150, 78), (W - 170, 30, 100),
                            (W / 2, 0, 0)):
        if size:
            lantern(img, x, 0, length, size, hexc(gold), glow, hexc(ink))
    if cat == 'hajj':
        kaaba(img, W / 2 + 30, 560, 190, hexc(gold))
    elif cat in ('eid_al_fitr', 'eid_al_adha'):
        crescent(img, W / 2, 440, 90, hexc(gold), glow)
    else:
        stars(img, rng, hexc(glow), (380, 300, W - 380, 560), 14)
    text_block(img, W / 2, 700, *txt, hexc(gold), is_light(p))
    d = ImageDraw.Draw(img)
    d.rectangle([0, S(H - 26), S(W), S(H)], fill=hexc(gold, 140))


def layout_medallion(img, cat, p, rng, txt):
    top, bot, gold, ink, glow = p
    img.alpha_composite(radial_glow(img.width, img.height, W / 2, 470, 520, hexc(glow), .35))
    frame(img, hexc(gold))
    rosette(img, W / 2, 400, 230, hexc(gold), 220)
    if cat == 'hajj':
        kaaba(img, W / 2 + 25, 480, 150, hexc(gold))
    elif cat == 'jumma':
        d = ImageDraw.Draw(img)
        dome(d, W / 2, 470, 170, 110, hexc(gold))
    elif cat == 'quotes':
        rosette(img, W / 2, 400, 120, hexc(gold))
    else:
        crescent(img, W / 2 + 6, 400, 80, hexc(gold), None)
    text_block(img, W / 2, 740, *txt, hexc(gold), is_light(p), max_w=820)


def layout_minimal(img, cat, p, rng, txt):
    top, bot, gold, ink, glow = p
    img.alpha_composite(radial_glow(img.width, img.height, W / 2, H / 2, 640, hexc(glow), .28))
    d = ImageDraw.Draw(img)
    # arch silhouettes repeating at the bottom (arcade)
    for i in range(-1, 7):
        x = 90 + i * 180
        d.line(sp(arch_path(x, 1090, 150, 260, 30)), fill=hexc(gold, 110), width=S(2.5))
    if cat == 'hajj':
        kaaba(img, W / 2 + 20, 400, 170, hexc(gold))
    elif cat == 'eid_al_fitr':
        fireworks(img, rng, [hexc(gold), hexc(glow)], 4)
        crescent(img, W / 2, 300, 75, hexc(gold), glow)
    else:
        crescent(img, W / 2, 300, 75, hexc(gold), glow)
        stars(img, rng, hexc(gold), (W / 2 - 260, 180, W / 2 + 260, 420), 10, 9)
    text_block(img, W / 2, 520, *txt, hexc(gold), is_light(p), ar_size=170)


LAYOUTS = [layout_skyline, layout_arch, layout_lanterns, layout_medallion, layout_minimal]


def draw_card(cat, i):
    rng = random.Random(f'{cat}-{i}')
    pals = PALETTES[cat]
    p = pals[(i + i // 5) % len(pals)]
    layout = LAYOUTS[i % len(LAYOUTS)]
    texts = TEXTS[cat]
    txt = texts[i] if cat == 'quotes' else texts[(i // len(LAYOUTS) + i) % len(texts)]
    img = gradient(hexc(p[0]), hexc(p[1]), S(W), S(H))
    layout(img, cat, p, rng, txt)
    return img.resize((W, H), Image.LANCZOS).convert('RGB')


def main():
    os.makedirs(OUT, exist_ok=True)
    base = datetime(2026, 11, 30, 8, 0)
    cats, cards, n = [], [], 0
    for order, cat in enumerate(PALETTES, start=1):
        cats.append({'id': cat, 'name': NAMES[cat], 'order': order})
        for i in range(10):
            n += 1
            cid = f'{cat}_{i + 1:02d}'
            path = f'{OUT}/{cid}.webp'
            draw_card(cat, i).save(path, 'WEBP', quality=82, method=6)
            url = f'asset:{path}'
            cards.append({
                'id': cid,
                'categoryId': cat,
                'thumbnailUrl': url,
                'imageUrl': url,
                'createdAt': (base - timedelta(hours=n * 7)).isoformat() + 'Z',
            })
            print(path, os.path.getsize(path) // 1024, 'KB')
    with open('assets/json/gallery_mock.json', 'w') as f:
        json.dump({'categories': cats, 'cards': cards}, f, indent=1)
        f.write('\n')


if __name__ == '__main__':
    main()
