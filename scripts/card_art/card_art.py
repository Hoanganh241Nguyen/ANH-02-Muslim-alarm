"""The illustrated card backgrounds: what each one shows, and how the painted
sheets become app assets.

Every card has a picture painted for it alone; nothing is taken from the
Islamic Gallery cards, the themes or any other artwork in the app.

  python3 scripts/card_art/card_art.py prompts   writes PROMPTS.md
  python3 scripts/card_art/card_art.py build     cuts sheets/*.png into assets

A sheet is one generated image holding several banners, top to bottom, in the
order of SHEETS below, then one spare banner that is thrown away: the image
generator puts its badge in the bottom right corner, so no card uses that part. Save it as sheets/<sheet name>.png (or .jpg / .webp).
Names match `CardArt` in lib/core/widgets/art_card.dart. Build needs Pillow and
numpy.
"""

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SHEET_DIR = HERE / "sheets"
OUT = ROOT / "assets/images/card_art"

STYLE = """\
Shared style: premium Islamic mobile app card backgrounds, rich painterly \
digital illustration, warm glowing golden light, deep emerald green palette \
with gold accents, soft depth, crisp detail. Each banner is a different scene \
with its own composition; do not repeat objects between banners. No faces, no \
text, no letters, no calligraphy, no numbers, no watermark, no logo, no \
rounded frames."""

SPARE = "completely empty: plain flat dark emerald green, no objects at all"

ROW_LAYOUT = """\
A sheet of exactly {n} wide horizontal banner illustrations stacked \
vertically in one column, filling the whole canvas edge to edge. All banners \
have the same height and span the full width, with square corners, separated \
only by a thin pure black horizontal line. No outer margin. In every banner \
the subject sits entirely in the RIGHT 45%, large, fully visible and not \
cropped, while the LEFT 55% is a calm, dark, smooth emerald green gradient, \
empty for text."""

TILE_LAYOUT = """\
A sheet of exactly {n} landscape illustrations stacked vertically in one \
column, filling the whole canvas edge to edge. All have the same height and \
span the full width, with square corners, separated only by a thin pure black \
horizontal line. No outer margin. The subject sits in the upper right; the \
bottom left of each is calm and dark, for text."""

HERO_LAYOUT = """\
A sheet of exactly {n} wide landscape illustrations stacked vertically in one \
column, filling the whole canvas edge to edge. All have the same height and \
span the full width, with square corners, separated only by a thin pure black \
horizontal line. No outer margin. In each the subject is centered, fully \
visible, not touching the edges, and the bottom edge melts into plain dark \
emerald green."""

# sheet: [(card, what it shows)]. Tall tiles first, then list cards.
SHEETS = {
    "01_azkar_tiles": [
        ("morning", "early morning: bright sun rising over dewy green hills, golden rays through olive branches, a small village mosque in the mist"),
        ("evening", "evening: deep dusk sky just after sunset, first stars, a calm lake and date palms, lit windows of a hillside village"),
    ],
    "02_azkar": [
        ("azkarReminder", "a golden bell ringing softly beside a small open book of supplications and a sprig of jasmine"),
        ("afterPrayer", "after the prayer: wooden tasbih beads resting on a neatly folded green prayer rug beside a mihrab niche"),
        ("sleep", "before sleep: a cozy made bed with soft pillows, a bedside lamp turned low, night window with stars"),
        ("waking", "waking up: a golden twin-bell alarm clock on a bedside table, curtains opening to sunrise light"),
        ("adhan", "hearing the adhan: a tall minaret balcony with loudspeakers, sound ripples of golden light, doves flying at dawn"),
    ],
    "03_azkar": [
        ("mosque", "entering the mosque: a grand carved wooden mosque door standing open, warm light inside, rows of shoes on a rack"),
        ("home", "entering and leaving home: a cozy house front door with steps, potted plants, door lamp glowing, key in the lock"),
        ("food", "eating: a family meal spread with a round loaf of bread, rice dish, soup bowl and salad on a low table"),
        ("travel", "travelling: an airplane above the clouds with a leather suitcase, a compass and a winding road below"),
        ("distress", "relief from worry: dark rain clouds parting over a stormy sea, a beam of golden light reaching a small boat"),
        ("forgiveness", "seeking forgiveness: two open hands raised in supplication in soft golden light, seen from behind, no face"),
    ],
    "04_azkar": [
        ("praise", "praising God: majestic mountains and a waterfall under a glowing sky, birds in flight"),
        ("iftar", "breaking the fast: three dates on a small plate with a glass of milk and a glass of water at sunset"),
        ("quranForgiveness", "a heart-shaped glowing light above an open gate in a garden, petals drifting"),
        ("quranRepentance", "repentance: a path turning back from dark woods towards a bright sunlit valley"),
        ("quranMercy", "mercy: gentle rain falling on dry earth, fresh green shoots sprouting, rainbow light"),
        ("quranReverence", "firm faith: a strong ancient tree with deep roots on a rock, golden sunlight through its crown"),
    ],
    "05_azkar": [
        ("quranFamily", "spouse and children: a family walking hand in hand in a garden, seen from behind, two small children between parents"),
        ("quranParents", "parents: a young hand holding an elderly hand, warm blanket and a cup of tea"),
        ("quranPatience", "patience: a small green sapling growing between stones in the desert, an hourglass beside it"),
        ("quranJustice", "justice and protection: a golden balance scale beside an ornate round shield"),
        ("quranRizq", "provision: a woven basket full of fruit and golden wheat sheaves in a field"),
        ("quranKnowledge", "knowledge: a stack of old leather books, an ink pot with a reed pen and an oil lamp"),
    ],
    "06_daily_tools": [
        ("quranDaily", "daily life: a sunny street market with fruit stalls, awnings and a bicycle"),
        ("toolQibla", "Qibla direction: an ornate golden compass whose needle points at a small Kaaba on the horizon"),
        ("toolNames", "the 99 names of Allah: a radiant circle of many small glowing golden medallions around a star of light, no writing"),
        ("toolQuran", "the Quran: an open Quran on a carved wooden stand with light rising from its pages, blurred unreadable lines"),
        ("toolCalendar", "Islamic calendar: a desk calendar with blank pages, a crescent moon ornament and phases of the moon above it"),
        ("toolTasbih", "tasbih: a string of polished green jade prayer beads with a gold tassel, lying in an elegant curve"),
    ],
    "07_tools": [
        ("toolMessage", "daily reminder: an elegant envelope with a gold wax seal, half open with golden light coming out"),
        ("toolGallery", "greeting cards: a fan of three ornate greeting cards with arch and crescent motifs, ribbon and flowers, no writing"),
        ("toolAzkar", "duas and azkar: two raised open hands with glowing sparks of light rising from the palms"),
        ("toolKhatm", "finishing the Quran: a closed green Quran with gold edges and a ribbon bookmark, laurel of golden leaves around it"),
        ("toolZakat", "zakat: gold coins pouring from a hand into a wooden charity box, small sprout growing from coins"),
        ("toolGuide", "wudu and salah guide: a blue ceramic water jug and basin next to an unrolled prayer rug with stepping footprints"),
    ],
    "08_tools_qada_ramadan": [
        ("toolQada", "making up missed prayers: an antique clock with an arrow of golden light turning backwards, prayer rug beneath"),
        ("toolRamadan", "Ramadan: a large hanging fanous lantern with colored glass and string lights"),
        ("toolFasting", "fasting: an empty plate with folded cutlery and an hourglass between a sun and a crescent moon"),
        ("qadaTotal", "a wooden abacus-like counter with five rows of beads and a small wall clock showing evening light"),
        ("qadaEntry", "a person seen from behind praying alone on a rug at a quiet window, late afternoon light"),
        ("ramadanStatus", "waiting for Ramadan: a town at night decorated with bunting and lights, thin new crescent over the rooftops"),
    ],
    "09_ramadan_calendar": [
        ("ramadanSuhoor", "suhoor: a pre-dawn kitchen table with eggs, flatbread, yogurt and a steaming teapot, dark blue window"),
        ("ramadanDua", "dua at iftar: hands raised over a table with dates and a water jug, sunset in the window, no face"),
        ("calendarToday", "a grand astrolabe of gold and green enamel with moon and stars engraved, glowing"),
        ("eventNewYear", "Islamic new year, the Hijrah: two camels crossing moonlit dunes towards a distant oasis town"),
        ("eventAshura", "Ashura: the sea parted with tall walls of water and a dry path glowing between them"),
        ("eventMawlid", "Mawlid: the Green Dome of Medina with its white minarets among roses and lights"),
    ],
    "10_calendar": [
        ("eventIsraMiraj", "Isra and Mi'raj: the golden Dome of the Rock at night with a staircase of light rising to the stars"),
        ("eventMidShaban", "the night of mid-Sha'ban: a huge full moon over a quiet courtyard with candles"),
        ("eventRamadan", "start of Ramadan: a crescent-sighting telescope on a hill, people's silhouettes looking at the new moon"),
        ("eventLaylatAlQadr", "Laylat al-Qadr: a night sky full of light descending in rays on a still desert, one lit tent"),
        ("eventEidAlFitr", "Eid al-Fitr: a tray of ma'amoul cookies and sweets, wrapped gifts and balloons"),
        ("eventArafah", "the day of Arafah: Mount Arafat with its white pillar, many pilgrims in white seen from afar"),
    ],
    "11_calendar_fasting": [
        ("eventEidAlAdha", "Eid al-Adha: a white sheep with a ribbon in a green meadow, tents of Mina behind"),
        ("fastRamadan", "fasting in Ramadan: a cannon of iftar on a fort wall at sunset with puff of smoke"),
        ("fastArafah", "fasting on Arafah: folded white ihram garments, sandals and a water flask on a rock in desert light"),
        ("fastAshura", "fasting on Ashura: a wooden staff lying on a shore with large curling waves behind"),
        ("fastTasua", "the ninth of Muharram: a desert well with a rope and bucket under a late waxing moon"),
        ("fastDhulHijjah", "first days of Dhu al-Hijjah: the Kaaba with pilgrims circling it, seen from above"),
    ],
    "12_fasting": [
        ("fastWhiteDays", "the white days: three bright full moons in a row over silver-white dunes"),
        ("fastMonday", "Monday fast: a covered clay pot and a single glass of water on a windowsill at sunrise"),
        ("fastThursday", "Thursday fast: a quiet courtyard fountain and a bowl of figs at golden sunset"),
        ("fastShawwal", "six days of Shawwal: six small lit candles in a row on a brass tray with flowers"),
        ("wudu", "ablution: clear water pouring from a brass tap into cupped hands, splashing drops, green leaves"),
    ],
    # The top of the "Reminder of the day" dialog, one for each message.
    "14_heroes": [
        ("hadithManners", "good manners: two neighbours' hands passing a bowl of warm food over a wooden garden gate with jasmine, evening light"),
        ("hadithHearts", "the heart, not the looks: a humble plain clay jar with radiant golden light shining out of it, next to a dull closed jewelled chest in the shade"),
    ],
    "15_heroes": [
        ("hadithSmallDeeds", "small steady deeds: single drops of water falling into a smooth bowl worn into a rock, rings on the water, young green plants around it"),
        ("hadithKindness", "kindness: a hand pouring water into a small dish for a thirsty ginger cat in a quiet tiled courtyard"),
    ],
    "16_heroes": [
        ("hadithGoodWord", "a good word or silence: a nightingale singing golden sparks on a blossoming branch above a perfectly still moonlit lake"),
    ],
    # The "You received a sacred message" sheet.
    "18_home": [
        ("prayersToday", "five prayers of the day: exactly five small ornate glass mosque lamps hanging in a row on golden chains at gently stepped heights, all glowing, with a soft prayer hall arcade of arches far behind"),
    ],
    "17_heroes": [
        ("sacredMessage", "a sacred message has arrived: a rolled parchment scroll tied with a gold ribbon and a wax seal, floating and radiating golden light above an open carved wooden box, framed by an ornate pointed arch window with golden geometric lattice, a large crescent moon and stars in the night sky behind"),
    ],
    # Redraws: a card named again here replaces the one from its first sheet.
    "13_redraws": [
        ("toolGuide", "wudu and salah guide: a blue and white ceramic water jug standing in a basin next to a half unrolled prayer rug"),
        ("eventMawlid", "Mawlid: the Green Dome of Medina with its white minarets, red roses and hanging lanterns"),
        ("toolKhatm", "finishing the Quran: a closed thick green book with gold page edges and a plain cover decorated only with a geometric star pattern, a ribbon bookmark, a laurel of golden leaves around it"),
        ("toolQada", "making up missed prayers: a tall antique grandfather pendulum clock with a ring of golden light sweeping backwards around it, in a quiet carpeted prayer hall"),
        ("forgiveness", "seeking forgiveness: a broken iron chain dissolving into golden sparks above a calm moonlit lake with a white lotus"),
    ],
}

ROW = (1080, 270)
TILE = (640, 540)
HERO = (1080, 810)


def shape(sheet):
    """The layout to ask for, the size of the asset, and its focus (x)."""
    if sheet.endswith("_tiles"):
        return TILE_LAYOUT, TILE, 1
    if sheet.endswith("_heroes"):
        return HERO_LAYOUT, HERO, 0.5
    return ROW_LAYOUT, ROW, 1


def prompt(sheet):
    cards = SHEETS[sheet]
    layout, _, _ = shape(sheet)
    subjects = [text for _, text in cards] + [SPARE]
    least = 3 if layout is HERO_LAYOUT else 4
    while len(subjects) < least:
        subjects.append(SPARE)
    scenes = "\n".join(f"{i}. {text}." for i, text in enumerate(subjects, 1))
    return f"{layout.format(n=len(subjects))}\n{STYLE}\nFrom top to bottom:\n{scenes}"


def write_prompts():
    parts = [
        "# Card art prompts",
        "",
        "Made by `card_art.py prompts`. Generate each one as a portrait 2:3 image "
        "(1024 × 1536 or larger), save it in `scripts/card_art/sheets/` under the "
        "name shown, then run `python3 scripts/card_art/card_art.py build`.",
    ]
    for sheet, cards in SHEETS.items():
        names = ", ".join(name for name, _ in cards)
        parts += ["", f"## {sheet}.png", "", f"Cards: {names}", "", "```text", prompt(sheet), "```"]
    (HERE / "PROMPTS.md").write_text("\n".join(parts) + "\n")
    print(f"{len(SHEETS)} prompts, {len({name for cards in SHEETS.values() for name, _ in cards})} cards")


def build():
    import numpy as np
    from PIL import Image, ImageOps

    def smooth(t):
        t = np.clip(t, 0, 1)
        return t * t * (3 - 2 * t)

    def seams(img):
        """The black lines between banners, as (first, last) rows. The banners
        are not always drawn equally tall, so nothing is assumed about them."""
        brightest = np.asarray(img).max(axis=2)
        rows = np.flatnonzero(np.percentile(brightest, 90, axis=1) < 30)
        groups = np.split(rows, np.flatnonzero(np.diff(rows) > 3) + 1)
        return [(int(g[0]), int(g[-1])) for g in groups if len(g)]

    missing = []
    for sheet, cards in SHEETS.items():
        path = next(
            (p for e in ("png", "jpg", "jpeg", "webp") if (p := SHEET_DIR / f"{sheet}.{e}").exists()),
            None,
        )
        if path is None:
            missing.append(sheet)
            continue
        img = Image.open(path).convert("RGB")
        lines = seams(img)
        if len(lines) < len(cards) - 1:
            raise SystemExit(f"{sheet}: found only {len(lines)} lines between banners")
        tops = [0] + [last for _, last in lines]
        bottoms = [first for first, _ in lines] + [img.height]
        _, size, focus = shape(sheet)
        for (name, _), top, bottom in zip(cards, tops, bottoms):
            # Leaves the black separator lines out.
            trim = max(3, round((bottom - top) * 0.015))
            banner = img.crop((trim, top + trim, img.width - trim, bottom - trim))
            banner = ImageOps.fit(banner, size, Image.LANCZOS, centering=(focus, 0.5))
            if size == ROW:
                # The text side fades out, so the skin's own color shows there.
                fade = 255 * smooth((np.linspace(0, 1, size[0]) - 0.30) / 0.30)
                banner.putalpha(
                    Image.fromarray(np.repeat(fade[None], size[1], 0).astype("uint8"))
                )
            banner.save(OUT / f"{name}.webp", quality=82, alpha_quality=80, method=6)
        print(f"{sheet}: {len(cards)} cards")
    if missing:
        print("Still missing:", ", ".join(missing))


if __name__ == "__main__":
    command = sys.argv[1] if len(sys.argv) > 1 else ""
    if command not in ("prompts", "build"):
        raise SystemExit(__doc__)
    write_prompts() if command == "prompts" else build()
