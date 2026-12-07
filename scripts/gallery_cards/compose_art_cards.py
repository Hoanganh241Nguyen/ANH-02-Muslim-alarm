#!/usr/bin/env python3
"""Turns the illustrated artworks in scripts/gallery_cards/art/ (made with
Figma AI, no text in them) into gallery cards: Arabic calligraphy, title and
line drawn on top in Amiri, saved to assets/images/gallery/<id>.webp, and
added (newest first) to assets/json/gallery_mock.json.

Run from the project root, after generate_cards.py:
    python3 scripts/gallery_cards/compose_art_cards.py
"""
import json
import os
import sys
from datetime import datetime, timedelta

from PIL import Image

sys.path.insert(0, os.path.dirname(__file__))
import generate_cards as g  # noqa: E402

ART = 'scripts/gallery_cards/art'

# art file, category, (Arabic, title, line), text top y, centre x, gold,
# light background (dark Latin text), max text width, optional
# (scrim colour, scrim height) behind the text
CARDS = [
    ('sheep', 'eid_al_adha',
     ('عيد أضحى مبارك', 'Eid al-Adha Mubarak', 'Taqabbal Allahu minna wa minkum'),
     120, 540, '8A5A12', True, 760),
    ('tasbih_hand', 'jumma',
     ('جمعة مباركة', "Jumu'ah Mubarak", 'May your Friday be blessed'),
     110, 540, 'F1D48E', False, 820),
    ('sujood', 'ramadan',
     ('رمضان كريم', 'Ramadan Kareem', 'Wishing you a blessed month'),
     150, 540, 'F6D892', False, 820),
    ('mosque_sunset', 'eid_al_fitr',
     ('عيد فطر مبارك', 'Eid al-Fitr Mubarak', 'May your Eid be filled with joy'),
     150, 540, 'FFF3D6', False, 760),
    ('kaaba', 'hajj',
     ('لبيك اللهم لبيك', 'Labbayk Allahumma Labbayk', 'Here I am, O Allah, here I am'),
     110, 540, '7A4E10', True, 820),
    ('beads_flatlay', 'quotes',
     ('ألا بذكر الله تطمئن القلوب', 'Verily, in the remembrance of Allah do hearts find rest.',
      'Quran 13:28'),
     300, 640, '2F5E44', True, 640),
    ('iftar', 'ramadan',
     ('رمضان مبارك', 'Ramadan Mubarak', 'May this month bring you peace'),
     90, 430, 'F3D08A', False, 640),
    ('cairo_lanterns', 'ramadan',
     ('رمضان كريم', 'Ramadan Kareem', 'Wishing you a blessed month'),
     80, 540, 'FFE3A3', False, 720),
    ('girl_rooftop', 'ramadan',
     ('رمضان مبارك', 'Ramadan Mubarak', 'May your days be full of light'),
     120, 470, 'FBE2A6', False, 680),
    ('quran_oil', 'ramadan',
     ('شهر القرآن', 'The Month of the Quran', 'Ramadan Kareem'),
     90, 540, 'F2CF8C', False, 760),
    ('father_son', 'jumma',
     ('جمعة مباركة', "Jumu'ah Mubarak", 'May your Friday be blessed'),
     100, 540, '1F5E4A', True, 760),
    ('mosque_interior', 'jumma',
     ('جمعة طيبة', "Blessed Jumu'ah", 'Remember Allah, and He will remember you'),
     70, 540, 'FFE7B0', False, 760, ('1A0A02', 520)),
    ('prayer_rug', 'jumma',
     ('جمعة مباركة', "Jumu'ah Mubarak", 'A blessed Friday to you and your family'),
     150, 540, '1E2A4A', True, 760),
]


def main():
    path = 'assets/json/gallery_mock.json'
    data = json.load(open(path))
    data['cards'] = [c for c in data['cards'] if not c['id'].endswith('_art')]
    newest = datetime(2026, 12, 6, 8, 0)
    added = []
    for n, (art, cat, txt, y, cx, gold, light, max_w, *rest) in enumerate(CARDS):
        img = Image.open(f'{ART}/{art}.png').convert('RGBA')
        img = img.resize((g.S(g.W), g.S(g.H)), Image.LANCZOS)
        if rest:  # busy art: darken behind the text, fading out by `height`
            color, height = rest[0]
            shade = Image.new('RGBA', img.size, g.hexc(color))
            mask = Image.linear_gradient('L').rotate(180).resize((img.width, g.S(height)))
            mask = mask.point(lambda v: int(v * .78))
            full = Image.new('L', img.size, 0)
            full.paste(mask, (0, 0))
            shade.putalpha(full)
            img.alpha_composite(shade)
        g.text_block(img, cx, y, *txt, g.hexc(gold), light, max_w=max_w, ar_size=140)
        cid = f'{cat}_{n + 1:02d}_art'
        out = f'{g.OUT}/{cid}.webp'
        img.resize((g.W, g.H), Image.LANCZOS).convert('RGB').save(out, 'WEBP', quality=80, method=6)
        print(out, os.path.getsize(out) // 1024, 'KB')
        url = f'asset:{out}'
        added.append({
            'id': cid,
            'categoryId': cat,
            'thumbnailUrl': url,
            'imageUrl': url,
            'createdAt': (newest - timedelta(minutes=n)).isoformat() + 'Z',
        })
    data['cards'] = added + data['cards']
    with open(path, 'w') as f:
        json.dump(data, f, indent=1)
        f.write('\n')


if __name__ == '__main__':
    main()
