#!/usr/bin/env python3
"""Draws the app's icon set: one geometry, two styles.

  python3 design/icons/build.py   ->  line/*.svg (currentColor), gold/*.svg,
                                      preview.html, and the line style as
                                      lib/core/widgets/app_glyphs.dart

Rules: 48 grid, 2.8 round strokes, mihrab arches and onion domes for frames,
one "jewel" per icon (an eight-pointed khatam star or a crescent).
"""
import math
import os

HERE = os.path.dirname(os.path.abspath(__file__))


def n(v):
    return f"{v:.2f}".rstrip("0").rstrip(".")


def poly(pts, close=True):
    return "M" + "L".join(f"{n(x)} {n(y)}" for x, y in pts) + ("Z" if close else "")


def star(cx, cy, r, turn=0.0, k=.7654):
    """Khatam: two squares laid over each other."""
    return poly([
        (cx + (r if i % 2 == 0 else r * k) * math.sin(math.radians(turn + i * 22.5)),
         cy - (r if i % 2 == 0 else r * k) * math.cos(math.radians(turn + i * 22.5)))
        for i in range(16)])


def jewel(cx, cy, r):
    """The same star with deeper points, to stay a star at 20 px."""
    return star(cx, cy, r * 1.08, 0, .64)


def circle(cx, cy, r):
    return f"M{n(cx - r)} {n(cy)}a{n(r)} {n(r)} 0 1 0 {n(2 * r)} 0a{n(r)} {n(r)} 0 1 0 {n(-2 * r)} 0Z"


def ellipse(cx, cy, rx, ry):
    return f"M{n(cx - rx)} {n(cy)}a{n(rx)} {n(ry)} 0 1 0 {n(2 * rx)} 0a{n(rx)} {n(ry)} 0 1 0 {n(-2 * rx)} 0Z"


def rect(x, y, w, h, r):
    return (f"M{n(x + r)} {n(y)}H{n(x + w - r)}a{n(r)} {n(r)} 0 0 1 {n(r)} {n(r)}V{n(y + h - r)}"
            f"a{n(r)} {n(r)} 0 0 1 {n(-r)} {n(r)}H{n(x + r)}a{n(r)} {n(r)} 0 0 1 {n(-r)} {n(-r)}"
            f"V{n(y + r)}a{n(r)} {n(r)} 0 0 1 {n(r)} {n(-r)}Z")


def moon(cx, cy, r, turn=40, bite=.8, off=.46):
    """Crescent whose horns point up and to the right (turn degrees)."""
    r2, d = r * bite, r * off
    a = (d * d + r * r - r2 * r2) / (2 * d)
    h = math.sqrt(r * r - a * a)
    t = math.radians(turn)
    ux, uy = math.sin(t), -math.cos(t)
    x1, y1 = cx + a * ux - h * uy, cy + a * uy + h * ux
    x2, y2 = cx + a * ux + h * uy, cy + a * uy - h * ux
    return (f"M{n(x1)} {n(y1)}A{n(r)} {n(r)} 0 1 1 {n(x2)} {n(y2)}"
            f"A{n(r2)} {n(r2)} 0 1 0 {n(x1)} {n(y1)}Z")


def arch(x0, x1, base, spring, top, close=True):
    """Pointed mihrab arch, curving up into its tip."""
    c, w, h = (x0 + x1) / 2, x1 - x0, spring - top
    return (f"M{n(x0)} {n(base)}V{n(spring)}C{n(x0)} {n(spring - h * .62)} {n(c - w * .17)} {n(top + h * .34)} {n(c)} {n(top)}"
            f"C{n(c + w * .17)} {n(top + h * .34)} {n(x1)} {n(spring - h * .62)} {n(x1)} {n(spring)}V{n(base)}" + ("Z" if close else ""))


def dome(cx, w, base, top):
    """Onion dome: swells past its foot, then draws into a tip."""
    h, f = base - top, w * .42
    return (f"M{n(cx - f)} {n(base)}C{n(cx - w * .64)} {n(base - h * .34)} {n(cx - w * .34)} {n(base - h * .62)} {n(cx)} {n(top)}"
            f"C{n(cx + w * .34)} {n(base - h * .62)} {n(cx + w * .64)} {n(base - h * .34)} {n(cx + f)} {n(base)}Z")


def ray(cx, cy, a, r1, r2):
    s, c = math.sin(math.radians(a)), -math.cos(math.radians(a))
    return f"M{n(cx + r1 * s)} {n(cy + r1 * c)}L{n(cx + r2 * s)} {n(cy + r2 * c)}"


def rays(cx, cy, angles, r1, r2):
    return "".join(ray(cx, cy, a, r1, r2) for a in angles)


# Roles: soft = tinted body, dark = the Kaaba's cloth, line = stroke,
# solid = filled like a line, gem = the jewel, edge = soft + line.
I = {}
GROUPS = []


def group(title):
    GROUPS.append((title, []))


def icon(name, label, *parts):
    I[name] = (label, parts)
    GROUPS[-1][1].append(name)


BOOK_L = "M24 15C19.5 11.8 13.5 10.8 6.5 11.4V30C13.5 29.4 19.5 30.6 24 33.6Z"
BOOK_R = "M24 15C28.5 11.8 34.5 10.8 41.5 11.4V30C34.5 29.4 28.5 30.6 24 33.6Z"
BELL = "M10.5 34C14 31 14 27.500 14 22.500C14 15 19.500 12.500 24 7.500C28.500 12.500 34 15 34 22.500C34 27.500 34 31 37.500 34Z"
# An open palm: three fingers side by side, then the heel of the hand.
HAND = ("M22.4 42.500V20C22.4 16.200 16.800 16.200 16.800 20V17.600C16.800 13.800 11.200 13.800 11.200 17.600V21.500"
        "C11.200 17.700 5.600 17.700 5.600 21.500V29C5.600 33.500 8.500 35.500 11.500 38V42.500Z")
FINGERS = "M16.800 20V28M11.200 21.500V28"


def mirror(d):
    """Flips an absolute M/L/H/V/C/Z path over x = 24."""
    import re
    out = []
    for c, body in re.findall(r"([MLHVCZ])([^MLHVCZ]*)", d):
        v = [float(x) for x in re.findall(r"-?\d+\.?\d*", body)]
        if c == "H":
            v = [48 - v[0]]
        elif c != "V":
            v = [48 - x if i % 2 == 0 else x for i, x in enumerate(v)]
        out.append(c + " ".join(n(x) for x in v))
    return "".join(out)


group("Điều hướng")
icon("home", "Trang chủ",
     ("edge", "M8 42V29.500H40V42Z"), ("edge", dome(24, 25, 29.5, 11.5)),
     ("free", moon(24, 6.2, 3.6, 25)), ("solid", arch(19.6, 28.4, 42, 36.5, 31.8)))
icon("compass", "La bàn Qibla",
     ("edge", circle(24, 25.5, 17)), ("line", rays(24, 25.5, (90, 180, 270), 12.6, 13.6)),
     ("line", "M24 17.200L29 27.500L24 36L19 27.500Z"), ("solid", "M24 17.200L29 27.500H19Z"),
     ("free", jewel(24, 8.6, 5.2)))
icon("quran", "Quran",
     ("edge", BOOK_L), ("edge", BOOK_R), ("line", "M14.500 31.500L31 43M33.500 31.500L17 43"),
     ("line", "M12.200 18.600C14.800 18.600 17 19 19 19.800M12.200 24.200C14.800 24.200 17 24.600 19 25.400"),
     ("gem", jewel(33, 21, 4.8)))
icon("tasbih", "Tasbih",
     *[("solid", circle(24 + 13.2 * math.sin(math.radians(a)), 19 - 13.2 * math.cos(math.radians(a)), 3.15))
       for a in (0, 33, 66, 99, 132, 228, 261, 294, 327)],
     ("free", jewel(24, 32.6, 5)), ("line", "M24 38V43.500M20.200 43.500L24 38.500L27.800 43.500"))

group("Công cụ")
icon("qibla", "Kaaba",
     ("dark", "M7 14.500L24 22V42L7 34.500Z"), ("dark", "M41 14.500L24 22V42L41 34.500Z"),
     ("soft", "M24 7L41 14.500L24 22L7 14.500Z"),
     ("gem", "M7 19.500L24 27L41 19.500V23.500L24 31L7 23.500Z"),
     ("line", "M24 7L41 14.500V34.500L24 42L7 34.500V14.500ZM7 14.500L24 22L41 14.500M24 31V42"),
     ("line", "M30 39V32.500L35 30.300V36.800"))
icon("names", "99 Danh xưng",
     ("soft", star(24, 24, 20)),
     ("line", poly([(24, 4), (44, 24), (24, 44), (4, 24)])), ("line", rect(9.86, 9.86, 28.28, 28.28, .6)),
     ("gem", jewel(24, 24, 7.6)))
icon("calendar", "Lịch Hồi giáo",
     ("soft", rect(6.5, 9.5, 35, 32.5, 7)), ("line", rect(6.5, 9.5, 35, 32.5, 7)),
     ("line", "M15.500 5.500V13M32.500 5.500V13M6.500 18.500H41.500"),
     ("gem", moon(22.6, 30.2, 7.2)), ("gem", jewel(30.4, 25.6, 2.9)))
icon("message", "Thông điệp",
     ("soft", "M12.500 13V35H35.500V13Z"), ("line", "M12.500 13.500V35M35.500 13.500V35"),
     ("edge", rect(7.5, 6, 33, 7.5, 3.75)), ("edge", rect(7.5, 34.8, 33, 7.5, 3.75)),
     ("gem", jewel(24, 24.2, 7)))
icon("gallery", "Thiệp Hồi giáo",
     ("edge", arch(7.5, 40.5, 42, 25, 5)), ("solid", "M14 42V37.500C14 32.500 20 31 24 26C28 31 34 32.500 34 37.500V42Z"),
     ("gem", moon(24, 18.6, 4.6)))
icon("azkar", "Cầu nguyện",
     ("edge", HAND), ("edge", mirror(HAND)), ("thin", FINGERS), ("thin", mirror(FINGERS)), ("free", jewel(24, 8.2, 5.2)))
icon("khatm", "Khatm",
     ("edge", "M11 36V10.500C11 8 13 6 15.500 6H37V31.500H15.500C13 31.500 11 33.500 11 36Z"),
     ("line", "M11 36C11 38.500 13 41 15.500 41H37V31.500"),
     ("gem", jewel(24, 18.7, 8.6)), ("cut", "M20.300 18.900L23 21.500L27.900 16.400"),
     ("solid", "M27.500 33.500H32.500V45L30 42.800L27.500 45Z"))
icon("zakat", "Zakat",
     ("edge", "M18 16C10.500 21 7 27.500 7 33C7 39 11 42 16.500 42H31.500C37 42 41 39 41 33C41 27.500 37.500 21 30 16Z"),
     ("line", "M18 16L14 7.500C17.500 9.800 20.500 5.500 24 7.500C27.500 5.500 30.500 9.800 34 7.500L30 16"),
     ("line", "M15.800 16H32.200"), ("gem", jewel(24, 29.4, 7.4)))
icon("guide", "Hướng dẫn Salah",
     ("edge", rect(9.5, 9, 29, 30, 2.5)), ("line", "M13.500 9V5M20.500 9V5M27.500 9V5M34.500 9V5M13.500 43V39M20.500 43V39M27.500 43V39M34.500 43V39"),
     ("line", arch(15.5, 32.5, 34, 25, 14)), ("gem", jewel(24, 26.2, 4.6)))
icon("qada", "Salah bù",
     ("soft", circle(24, 24.5, 17.5)), ("line", "M6.500 24.500A17.500 17.500 0 1 0 12.300 11.500L6.500 16.700M6.500 7.500V16.700H15.700"),
     ("bold", "M24 14.500V24.500L31 28.800"))
icon("ramadan", "Ramadan",
     ("line", circle(24, 5.6, 2.2)), ("edge", dome(24, 15, 16, 8)),
     ("edge", "M17 16H31L35.500 22V33L31 38.500H17L12.500 33V22Z"),
     ("line", "M18.500 38.500L17 43H31L29.500 38.500"), ("gem", moon(23.6, 27.6, 5.8)), ("gem", jewel(29.2, 23.2, 2)))
icon("fasting", "Nhịn ăn",
     ("edge", ellipse(16.4, 22.6, 4, 5.2)), ("edge", ellipse(31.6, 22.6, 4, 5.2)), ("edge", ellipse(24, 20.6, 4, 5.2)),
     ("body", "M6.500 26H41.500C41.500 34.500 34.500 40 24 40C13.500 40 6.500 34.500 6.500 26Z"), ("line", "M17.500 43.500H30.500"),
     ("free", moon(24, 8.4, 4.9)))
icon("more", "Xem thêm",
     ("edge", rect(6.5, 6.5, 14.5, 14.5, 4.5)), ("edge", rect(6.5, 27, 14.5, 14.5, 4.5)), ("edge", rect(27, 27, 14.5, 14.5, 4.5)),
     ("free", jewel(34.25, 13.75, 9.6)))
icon("tracker", "Theo dõi Salah",
     ("edge", arch(9, 39, 42, 18, 4.5)), ("line", "M15.500 25L17.700 27.200L21.500 23.200M26.500 25.300H32.500M15.500 34L17.700 36.200L21.500 32.200M26.500 34.300H32.500"),
     ("gem", jewel(24, 14.6, 4)))
icon("wudu", "Wudu",
     ("edge", "M24 5C27 12.500 38 18.500 38 29A14 14 0 0 1 10 29C10 18.500 21 12.500 24 5Z"), ("gem", jewel(24, 28.8, 6.4)))

group("Giờ cầu nguyện")
SEA = "M5.500 36H42.500"
icon("fajr", "Fajr",
     ("edge", "M15.500 36A8.500 8.500 0 0 1 32.500 36Z"), ("line", SEA + "M14 42.500H34"),
     ("line", rays(24, 36, (-62, 62), 13.2, 17)), ("free", moon(24, 13.6, 8)))
icon("dhuhr", "Dhuhr",
     ("edge", circle(24, 24, 9.5)), ("line", rays(24, 24, range(0, 360, 45), 15.6, 19.6)), ("gem", jewel(24, 24, 5)))
icon("asr", "Asr",
     ("edge", "M11 38V21L16 12.500L21 21V38Z"), ("line", "M5.500 38H42.500M21 38L34 31"),
     ("free", circle(33.6, 14.8, 5.2)), ("line", rays(33.6, 14.8, (0, 60, 120, 180, 240, 300), 8.6, 10.4)))
icon("maghrib", "Maghrib",
     ("edge", "M11.500 32A12.500 12.500 0 0 1 36.500 32Z"), ("line", "M5.500 32H42.500M11 38H37M17.500 43.500H30.500"),
     ("line", rays(24, 32, (-68, -34, 0, 34, 68), 17, 20.6)), ("gem", jewel(24, 26.4, 3.8)))
icon("isha", "Isha",
     ("edge", moon(21.8, 25.6, 17, 42, .78, .48)), ("free", jewel(33.4, 14.6, 5.6)), ("free", jewel(38.8, 26.4, 2.8)))

group("Tiện ích")
icon("settings", "Cài đặt", ("edge", star(24, 24, 19.5, 22.5, .83)), ("line", circle(24, 24, 8.6)), ("gem", jewel(24, 24, 4.2)))
icon("theme", "Giao diện",
     ("edge", "M24 6C13.500 6 5.500 14 5.500 24C5.500 34 13.500 42 23.500 42C26.700 42 28.600 39.900 28.600 37.300C28.600 34.200 26.200 33.600 26.200 31C26.200 28.800 28 27.300 30.400 27.300H35C39.500 27.300 42.500 24.300 42.500 20.300C42.500 12 34.500 6 24 6Z"),
     ("gem", jewel(14.6, 24.4, 3.5)), ("gem", jewel(19.6, 14.8, 3.5)), ("gem", jewel(30.6, 14.8, 3.5)))
icon("premium", "Premium",
     ("edge", "M9.500 35.500L6.500 16.500L15.800 23.500C20 20.500 22.600 15.500 24 9.500C25.400 15.500 28 20.500 32.200 23.500L41.500 16.500L38.500 35.500Z"),
     ("line", "M10.500 41.500H37.500"), ("gem", jewel(24, 27.8, 5)), ("solid", circle(24, 6.6, 2.2)), ("solid", circle(6.3, 13.6, 2.2)), ("solid", circle(41.7, 13.6, 2.2)))
icon("wheel", "Vòng quay",
     *[("soft", f"M24 26L{n(24 + 16.5 * math.sin(math.radians(a)))} {n(26 - 16.5 * math.cos(math.radians(a)))}A16.500 16.500 0 0 1 {n(24 + 16.5 * math.sin(math.radians(a + 45)))} {n(26 - 16.5 * math.cos(math.radians(a + 45)))}Z") for a in (22.5, 112.5, 202.5, 292.5)],
     ("line", circle(24, 26, 16.5)), ("thin", rays(24, 26, [22.5 + 45 * i for i in range(8)], 6, 16.5)),
     ("gem", jewel(24, 26, 6)), ("solid", "M24 13.500L19.200 4.500H28.800Z"))
icon("location", "Vị trí",
     ("edge", "M24 43.500C21 36 9.500 30 9.500 19A14.500 14.500 0 0 1 38.500 19C38.500 30 27 36 24 43.500Z"), ("gem", jewel(24, 19.4, 6.8)))
icon("flame", "Chuỗi ngày",
     ("edge", "M25 4.500C26 12.500 38 17.500 38 29.500A14 14 0 0 1 10 29.500C10 23.500 13 19.800 16 16.800C16.800 20.200 18.600 21.800 20.600 22C19.800 15.500 21.200 9 25 4.500Z"), ("gem", jewel(24, 31, 5.6)))
icon("bell", "Thông báo", ("edge", BELL), ("line", "M19.500 38.800C20.300 41 22 42 24 42C26 42 27.700 41 28.500 38.800"), ("gem", jewel(24, 23.6, 5)))
icon("bell_ring", "Adhan",
     ("edge", BELL), ("line", "M19.500 38.800C20.300 41 22 42 24 42C26 42 27.700 41 28.500 38.800M9.800 9.500C7.500 12 6 15.200 5.700 18.800M38.200 9.500C40.500 12 42 15.200 42.300 18.800"), ("gem", jewel(24, 23.6, 5)))
icon("bell_off", "Tắt báo", ("edge", BELL), ("line", "M19.500 38.800C20.300 41 22 42 24 42C26 42 27.700 41 28.500 38.800"), ("slash", "M8 8L40 40"))
icon("search", "Tìm kiếm", ("edge", circle(21, 21, 14.5)), ("line", "M32 32L42 42"), ("gem", jewel(21, 21, 6)))
icon("bookmark", "Đánh dấu", ("edge", "M11.500 42.500V13C11.500 9 14.500 6 18.500 6H29.500C33.500 6 36.500 9 36.500 13V42.500L24 34Z"), ("gem", jewel(24, 19, 6.2)))
icon("favorite", "Yêu thích", ("edge", "M24 41.500C15 35 6 28.500 6 18.500A9.600 9.600 0 0 1 24 13.500A9.600 9.600 0 0 1 42 18.500C42 28.500 33 35 24 41.500Z"), ("gem", jewel(24, 24, 6)))
icon("bookmark_on", "Đã đánh dấu", ("on", "M11.500 42.500V13C11.500 9 14.500 6 18.500 6H29.500C33.500 6 36.500 9 36.500 13V42.500L24 34Z" + jewel(24, 19.4, 8.2)))
icon("favorite_on", "Đã thích", ("on", "M24 41.500C15 35 6 28.500 6 18.500A9.600 9.600 0 0 1 24 13.500A9.600 9.600 0 0 1 42 18.500C42 28.500 33 35 24 41.500Z" + jewel(24, 24, 8)))
icon("flame_on", "Chuỗi đang giữ", ("on", "M25 4.500C26 12.500 38 17.500 38 29.500A14 14 0 0 1 10 29.500C10 23.500 13 19.800 16 16.800C16.800 20.200 18.600 21.800 20.600 22C19.800 15.500 21.200 9 25 4.500Z" + jewel(24, 31, 7.4)))
icon("play", "Phát", ("edge", star(24, 24, 20)), ("gem", "M20 16.200L32 24L20 31.800Z"))
icon("pause", "Dừng", ("edge", star(24, 24, 20)), ("gem", rect(17.2, 16.5, 5, 15, 1.6)), ("gem", rect(25.8, 16.5, 5, 15, 1.6)))
icon("audio", "Nghe", ("line", "M8 33V24C8 13.500 18.500 12.500 24 5.500C29.500 12.500 40 13.500 40 24V33"), ("edge", rect(6.500, 27, 9, 14.5, 4.2)), ("edge", rect(32.5, 27, 9, 14.5, 4.2)), ("free", jewel(24, 26, 5)))
icon("sound", "Âm thanh", ("edge", "M6.500 18.500H14L25 9V39L14 29.500H6.500Z"), ("line", "M37 12C40 15.200 41.700 19.400 41.700 24C41.700 28.600 40 32.800 37 36"), ("free", jewel(32.2, 24, 4)))
icon("download", "Tải về", ("line", "M24 6V25.500M15.500 18.500L24 27L32.500 18.500"), ("edge", "M6.500 28.500V35C6.500 39 9 41.500 13 41.500H35C39 41.500 41.500 39 41.500 35V28.500H33C32 32.200 28.500 34.500 24 34.500C19.500 34.500 16 32.200 15 28.500Z"))
icon("share", "Chia sẻ", ("line", "M17 21.200L31 13.800M17 26.800L31 34.200"), ("free", jewel(12, 24, 6.4)), ("edge", circle(35.5, 11.5, 5.2)), ("edge", circle(35.5, 36.5, 5.2)))
icon("lock", "Khoá", ("line", "M13.500 21V17C13.500 10.500 20.500 9.500 24 5C27.500 9.500 34.500 10.500 34.500 17V21"), ("edge", rect(8.5, 21, 31, 21, 6)), ("gem", jewel(24, 31.5, 5.6)))
icon("done", "Hoàn thành", ("edge", star(24, 24, 20)), ("bold", "M16 24.500L21.600 30L32.200 18.800"))
icon("language", "Ngôn ngữ", ("edge", circle(24, 24, 18)), ("line", "M6 24H42M24 6C18.500 11.500 16 17.500 16 24C16 30.500 18.500 36.500 24 42C29.500 36.500 32 30.500 32 24C32 17.500 29.500 11.500 24 6"), ("gem", jewel(24, 24, 5.4)))
icon("clock", "Giờ", ("edge", circle(24, 24, 18)), ("line", rays(24, 24, (90, 180, 270), 13, 13.2)), ("gem", jewel(24, 11.8, 3.4)), ("bold", "M24 19V24.500L30.500 28.500"))
icon("gift", "Quà", ("edge", rect(9, 23, 30, 19, 3.5)), ("edge", rect(6.5, 15, 35, 8, 2.6)), ("line", "M24 15V42M24 15C20 4.500 10.500 6.500 13.500 12.200C14.600 14.200 17 15 24 15C31 15 33.400 14.200 34.500 12.200C37.500 6.500 28 4.500 24 15"), ("gem", jewel(24, 31, 5)))
icon("info", "Thông tin", ("edge", star(24, 24, 20)), ("line", "M24 23V32"), ("gem", jewel(24, 16, 3.2)))
icon("offline", "Ngoại tuyến", ("edge", "M14 37.500A9 9 0 0 1 13 19.600A12 12 0 0 1 35.600 18.800A9.500 9.500 0 0 1 34.500 37.500Z"), ("slash", "M8.500 8.500L40.500 41.500"))

group("Duas và ngày nhịn")
PERSON = lambda x, y, r, w, b: (circle(x, y, r), f"M{n(x - w)} {n(b)}C{n(x - w)} {n(y + r + 4)} {n(x - w * .5)} {n(y + r + 2.6)} {n(x)} {n(y + r + 2.6)}C{n(x + w * .5)} {n(y + r + 2.6)} {n(x + w)} {n(y + r + 4)} {n(x + w)} {n(b)}Z")
icon("alarm", "Thức dậy",
     ("edge", circle(24, 26, 15)), ("line", "M6.500 13.500L13 7.500M41.500 13.500L35 7.500M13.600 37L10 41.500M34.400 37L38 41.500"),
     ("bold", "M24 18.500V26.500L29.500 30"))
icon("minaret", "Nghe Adhan",
     ("edge", "M18.500 42.500V22H29.500V42.500Z"), ("edge", rect(15, 17.5, 18, 5, 1.5)), ("edge", dome(24, 13, 17.5, 8.5)),
     ("free", moon(24, 5, 2.8, 25)), ("gem", jewel(24, 31, 4.2)),
     ("line", "M10.500 12.500C8.500 15 7.500 17.300 7.500 20C7.500 22.700 8.500 25 10.500 27.500M37.500 12.500C39.500 15 40.500 17.300 40.500 20C40.500 22.700 39.500 25 37.500 27.500"))
icon("mosque", "Nhà thờ Hồi giáo",
     ("edge", "M13.500 42V28H34.500V42Z"), ("edge", dome(24, 21, 28, 12.5)), ("free", moon(24, 7.4, 3.4, 25)),
     ("edge", "M5.500 42V18L8.500 12.500L11.500 18V42Z"), ("edge", "M36.500 42V18L39.500 12.500L42.500 18V42Z"),
     ("solid", arch(20, 28, 42, 36.5, 31.6)))
icon("house", "Nhà",
     ("edge", "M10 21.500V37.500C10 40 11.800 42 14.500 42H33.500C36.200 42 38 40 38 37.500V21.500L24 8.500Z"), ("line", "M5.500 25.500L24 8.500L42.500 25.500"),
     ("solid", arch(19.2, 28.8, 42, 33.5, 27.5)))
icon("food", "Bữa ăn",
     ("body", "M6.500 25.500H41.500C41.500 34 34.500 40 24 40C13.500 40 6.500 34 6.500 25.500Z"), ("line", "M17.500 43.500H30.500"),
     ("line", "M15.500 19.500C13.500 16.500 17.500 14.500 15.500 11M24 19.500C22 15.500 26 12.500 24 8.500M32.500 19.500C30.500 16.500 34.500 14.500 32.500 11"), ("gem", jewel(24, 32.4, 4.2)))
icon("travel", "Đi đường",
     ("edge", "M42 6.500L5.500 20.500L19.500 28.500L27.500 42.500Z"), ("line", "M42 6.500L19.500 28.500"), ("free", jewel(11.5, 37, 4.6)))
icon("rain", "Lo buồn",
     ("edge", "M14 30A8.500 8.500 0 0 1 13 13.200A11.500 11.500 0 0 1 35 12.400A9 9 0 0 1 34.500 30Z"),
     ("line", "M15.500 35.500L13.500 41M32.500 35.500L30.500 41"), ("free", jewel(23.5, 39, 4.4)))
icon("renew", "Sám hối",
     ("soft", circle(24, 24.5, 17.5)), ("line", "M6.500 24.500A17.500 17.500 0 1 0 12.300 11.500L6.500 16.700M6.500 7.500V16.700H15.700"), ("gem", jewel(24, 24.8, 7.2)))
icon("family", "Gia đình",
     *[("edge", d) for d in PERSON(11.5, 13, 4.8, 6.4, 42) + PERSON(36.5, 13, 4.8, 6.4, 42)],
     ("free", jewel(24, 9, 4)), ("solid", circle(24, 27.4, 3)), ("solid", "M20.600 43.400V36.500C20.600 31 27.400 31 27.400 36.500V43.400Z"))
icon("parents", "Cha mẹ",
     *[("edge", d) for d in PERSON(14.5, 14.5, 5.6, 8.5, 42) + PERSON(33.5, 14.5, 5.6, 8.5, 42)],
     ("gem", "M24 12C21.500 10.300 19.400 8.500 19.400 6.200A2.450 2.450 0 0 1 24 5A2.450 2.450 0 0 1 28.600 6.200C28.600 8.500 26.500 10.300 24 12Z"))
icon("patience", "Kiên nhẫn",
     ("edge", "M24 39C15 37.500 7 32 5.500 21.500C12 21.500 18 24.500 21 29.500Z"), ("edge", "M24 39C33 37.500 41 32 42.500 21.500C36 21.500 30 24.500 27 29.500Z"),
     ("edge", "M24 39C17 32.500 16 22.500 24 13C32 22.500 31 32.500 24 39Z"), ("free", jewel(24, 7, 4.2)), ("line", "M14 43.500H34"))
icon("justice", "Công lý",
     ("line", "M24 12V41.500M14.500 41.500H33.500M9 15L24 12.500L39 15M10.500 15L5.500 28M10.500 15L15.500 28M37.500 15L32.500 28M37.500 15L42.500 28"),
     ("body", "M4.500 28H16.500C16.500 32.500 14 34.500 10.500 34.500C7 34.500 4.500 32.500 4.500 28Z"), ("body", "M31.500 28H43.500C43.500 32.500 41 34.500 37.500 34.500C34 34.500 31.500 32.500 31.500 28Z"),
     ("free", jewel(24, 8, 4.6)))
icon("rizq", "Rizq",
     ("line", "M24 43V16"), ("edge", "M24 14.500C20.500 11.500 20.500 8 24 4.500C27.500 8 27.500 11.500 24 14.500Z"),
     *[("edge", d) for y in (24, 34) for d in (f"M24 {y}C23.500 {y - 6.5} 19 {y - 9} 12.500 {y - 9}C13 {y - 2.5} 17.500 {y} 24 {y}Z", f"M24 {y}C24.500 {y - 6.5} 29 {y - 9} 35.500 {y - 9}C35 {y - 2.5} 30.500 {y} 24 {y}Z")],
     ("line", "M17 43H31"))
icon("knowledge", "Kiến thức",
     ("edge", "M24 10L43 19L24 28L5 19Z"), ("edge", "M12.500 22.800V33C15.500 36.500 19.500 38 24 38C28.500 38 32.500 36.500 35.500 33V22.800L24 28Z"),
     ("line", "M43 19V31"), ("free", jewel(43, 34.5, 3.6)))
icon("today", "Hằng ngày",
     ("edge", rect(6.5, 9.5, 35, 32.5, 7)), ("line", "M15.500 5.500V13M32.500 5.500V13M6.500 18.500H41.500"), ("gem", jewel(24, 30.2, 7.4)))
icon("mountain", "Arafah",
     ("edge", "M4.500 40L18 17L26 30.500L31 23L43.500 40Z"), ("free", circle(33.5, 12, 4.6)), ("line", "M13.500 24.700L18 28L22.200 24"))
icon("waves", "Ashura",
     ("line", "M5.500 32C9 28.500 12.500 28.500 16 32C19.500 35.500 23 35.500 26.500 32C30 28.500 33.500 28.500 37 32C38.800 33.800 40.600 34.600 42.500 34.600M5.500 41C9 37.500 12.500 37.500 16 41C19.500 44.500 23 44.500 26.500 41C30 37.500 33.500 37.500 37 41C38.800 42.800 40.600 43.600 42.500 43.600"),
     ("edge", "M10 23.500A14 14 0 0 1 38 23.500Z"), ("gem", jewel(24, 17.6, 4)))
icon("full_moon", "Ngày trắng",
     ("edge", circle(24, 24, 17.5)), ("solid", circle(17, 19, 2.8)), ("solid", circle(21, 32, 2.2)), ("gem", jewel(30, 25, 4.8)))
icon("festive", "Lễ",
     ("free", jewel(24, 24, 8)), ("line", rays(24, 24, range(0, 360, 45), 13.2, 19.5)), ("solid", "".join(circle(24 + 17 * math.sin(math.radians(a)), 24 - 17 * math.cos(math.radians(a)), 1.7) for a in (22.5, 112.5, 202.5, 292.5))))
icon("forbidden", "Không được",
     ("edge", circle(24, 24, 18)), ("line", "M11.500 11.500L36.500 36.500"))
icon("video", "Xem video", ("edge", rect(5.5, 9, 37, 30, 7)), ("gem", "M19.500 16.500L31.500 24L19.500 31.500Z"))
icon("unlock", "Mở khoá", ("line", "M13.500 21V16C13.500 9.500 20.500 8.500 24 4.500C26.600 8.500 32 9.500 33.800 13"), ("edge", rect(8.5, 21, 31, 21, 6)), ("gem", jewel(24, 31.5, 5.6)))
icon("voice", "Giọng đọc",
     *[("edge", d) for d in PERSON(18, 15, 6.6, 11.5, 42)], ("line", "M31.500 10.500C33 12.500 33.500 14.200 33.500 16.500C33.500 18.800 33 20.500 31.500 22.500M37.500 6.500C40 9.800 41 13 41 16.500C41 20 40 23.200 37.500 26.500"), ("gem", jewel(18, 34.6, 4)))
icon("rate", "Đánh giá",
     ("edge", "M24 5.500L29.600 17L42.300 18.800L33.100 27.700L35.300 40.300L24 34.300L12.700 40.300L14.900 27.700L5.700 18.800L18.400 17Z"), ("gem", jewel(24, 24.4, 5)))
icon("people", "Mời bạn bè",
     *[("edge", d) for d in PERSON(17, 16, 6.2, 11, 41)], ("line", "M30 10.200A6.200 6.200 0 0 1 30 21.800M33 26.200C38.500 27.500 41.500 33 41.500 41"), ("gem", jewel(17, 33.8, 4)))

LINE_W, THIN_W = 2.8, 1.7


def svg(name, gold):
    label, parts = I[name]
    line = "url(#l)" if gold else "currentColor"
    out, mask = [], ""
    uses_soft = False

    def stroke(d, w=LINE_W, extra=""):
        out.append(f'<path d="{d}" fill="none" stroke="{line}" stroke-width="{w}"{extra}/>')

    def fill(d, paint, op=None):
        out.append(f'<path d="{d}" fill="{paint}"' + (f' fill-opacity="{op}"' if op else "") + "/>")

    for role, d in parts:
        if role in ("soft", "edge", "body", "dark"):
            if gold:
                fill(d, "url(#k)" if role == "dark" else "url(#b)")
            else:
                fill(d, "currentColor", ".38" if role == "dark" else ".2")
        if role in ("line", "edge", "body"):
            stroke(d)
        elif role == "thin":
            stroke(d, THIN_W)
        elif role == "on":  # switched on: solid, the star left out of it
            out.append(f'<path d="{d}" fill="{line}" fill-rule="evenodd" stroke="{line}" stroke-width="{LINE_W}"/>')
        elif role == "bold":
            out.append(f'<path d="{d}" fill="none" stroke="{"url(#g)" if gold else "currentColor"}" stroke-width="3.8"/>')
        elif role == "solid":
            fill(d, line)
        elif role == "gem":
            fill(d, "url(#g)" if gold else "currentColor")
        elif role == "free":
            fill(d, "url(#g)" if gold else "currentColor")
            if gold:
                stroke(d, 1.5)
        elif role == "cut":
            out.append(f'<path d="{d}" fill="none" stroke="{"#0B5C46" if gold else "#CUT"}" stroke-width="2.6"/>')
        elif role == "slash":  # a gap on both sides keeps it apart
            out[:] = ['<defs><mask id="s" maskUnits="userSpaceOnUse" x="0" y="0" width="48" height="48">'
                      f'<path d="M0 0H48V48H0Z" fill="#fff"/><path d="{d}" stroke="#000" stroke-width="8.600"/></mask></defs>'
                      '<g mask="url(#s)">' + "".join(out) + "</g>"]
            out.append(f'<path d="{d}" fill="none" stroke="{"#E0564F" if gold else "currentColor"}" stroke-width="3.4"/>')
    body = "".join(out)
    if "#CUT" in body:  # a real hole, so any background shows through it
        i = body.index('<path d="' + [d for r, d in parts if r == "cut"][0])
        j = body.index("/>", i) + 2
        cut = body[i:j].replace("#CUT", "#000")
        gem = [d for r, d in parts if r == "gem"][0]
        g = f'<path d="{gem}" fill="currentColor"/>'
        mask = f'<defs><mask id="m" maskUnits="userSpaceOnUse" x="0" y="0" width="48" height="48"><path d="M0 0H48V48H0Z" fill="#fff"/>{cut}</mask></defs>'
        body = body[:i] + body[j:]
        body = body.replace(g, f'<g mask="url(#m)">{g}</g>')
    defs = ""
    if gold:
        def grad(i, stops):
            s = "".join(f'<stop offset="{o}" stop-color="{c}"/>' for o, c in stops)
            return f'<linearGradient id="{i}" gradientUnits="userSpaceOnUse" x1="14" y1="3" x2="32" y2="45">{s}</linearGradient>' if f"url(#{i})" in body else ""
        defs = "<defs>" + grad("l", ((0, "#F3CF78"), (.5, "#D9A441"), (1, "#B07C28"))) \
            + grad("b", ((0, "#22A67E"), (1, "#0A5A45"))) + grad("k", ((0, "#24332E"), (1, "#0B1512"))) \
            + grad("g", ((0, "#FFF4D2"), (.55, "#FBDD93"), (1, "#EDBE5C"))) + "</defs>"
    return ('<svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" viewBox="0 0 48 48" '
            f'fill="none" stroke-linecap="round" stroke-linejoin="round">{defs}{mask}{body}</svg>\n')


def dart():
    """The line style for the app, painted by AppIcon / GlyphIcon."""
    camel = {k: "".join(w.title() if i else w for i, w in enumerate(k.split("_"))) for k in I}
    out = ["// Generated by design/icons/build.py: do not edit.", "",
           "/// The app's own icons. Drawn by GlyphIcon, or by AppIcon in place of a",
           "/// Material icon.", "enum AppGlyph {", *[f"  {camel[k]}," for k in I], "}", "",
           "/// How a path is painted (see `I` in design/icons/build.py).",
           "enum GlyphRole { soft, edge, body, dark, line, thin, bold, solid, gem, free, on, cut, slash }", "",
           "const Map<AppGlyph, List<(GlyphRole, String)>> glyphPaths = {"]
    for k, (_, parts) in I.items():
        out.append(f"  AppGlyph.{camel[k]}: [")
        out += [f"    (GlyphRole.{r}, '{d}')," for r, d in parts]
        out.append("  ],")
    return "\n".join(out + ["};", ""])


def uniq(s, p):
    import re
    return re.sub(r'(id="|url\(#)(\w)', lambda m: f"{m[1]}{p}{m[2]}", s)


def main():
    for style in ("line", "gold"):
        os.makedirs(os.path.join(HERE, style), exist_ok=True)
        for name in I:
            with open(os.path.join(HERE, style, f"{name}.svg"), "w") as f:
                f.write(svg(name, style == "gold"))
    ids = [0]

    def cell(name, gold, size):
        ids[0] += 1
        return f'<i style="width:{size}px">{uniq(svg(name, gold), f"i{ids[0]}")}</i>'

    def board(cls, gold, title, note):
        h = f'<section class="{cls}"><h2>{title}</h2><p>{note}</p>'
        for g, names in GROUPS:
            h += f"<h3>{g}</h3><div class=grid>" + "".join(
                f"<figure>{cell(x, gold, 52)}<figcaption>{I[x][0]}</figcaption></figure>" for x in names) + "</div>"
        return h + "</section>"

    tools = ["qibla", "names", "quran", "calendar", "tasbih", "more"]
    tab = ["home", "compass", "quran", "tasbih", "settings"]

    def phone(cls, gold):
        h = f'<section class="{cls} real"><h2>Đúng cỡ trong app</h2><div class=tools>'
        h += "".join(f"<figure><b>{cell(x, gold, 28)}</b><figcaption>{I[x][0]}</figcaption></figure>" for x in tools) + "</div>"
        h += "<div class=tab>" + "".join(cell(x, gold, 26) for x in tab) + "</div>"
        h += "<div class=tab>" + "".join(cell(x, gold, 20) for x in ("fajr", "dhuhr", "asr", "maghrib", "isha", "bell_ring", "flame", "location")) + "</div>"
        return h + "</section>"

    css = """
*{box-sizing:border-box;margin:0}body{font:14px/1.4 -apple-system,'Segoe UI',Roboto,sans-serif;background:#06140f;padding:28px;color:#f5eed9}
h1{font-size:26px;margin-bottom:4px}body>p{opacity:.75;margin-bottom:22px}main{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,560px),1fr));gap:22px}
section{border-radius:24px;padding:24px;background:#0c2c23;border:1px solid #ecc96b40}section.day{background:#fbf8ef;color:#17342b;border-color:#0f766e30}
h2{font-size:19px}section>p{opacity:.72;margin:3px 0 6px}h3{font-size:13px;opacity:.65;margin:18px 0 10px}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(82px,1fr));gap:16px 6px}figure{text-align:center}figcaption{font-size:11.5px;opacity:.85;margin-top:6px}
i{display:inline-block;line-height:0}i svg{width:100%;height:auto}.mono i{color:#ecc96b}.day.mono i{color:#0c6b58}
.tools{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin:14px 0;max-width:340px}.tools figure{border:1px solid #ecc96b38;border-radius:18px;padding:12px 4px 9px;background:#ffffff0f}
.day .tools figure{background:#fff;border-color:#0f766e26}.tools b{display:inline-grid;place-items:center;width:46px;height:46px;border-radius:14px;background:#ecc96b1f}.day .tools b{background:#0f766e14}
.tab{display:flex;justify-content:space-between;max-width:340px;padding:14px 20px;border-radius:20px;background:#0000002e;margin-top:10px}.day .tab{background:#0f766e12}
"""
    html = ('<!DOCTYPE html><html lang="vi"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
            f"<title>Bộ icon Quran Pro</title><style>{css}</style><h1>Bộ icon Quran Pro</h1><p>{len(I)} icon, hai kiểu. Cùng một nét vẽ, mỗi icon có một viên ngọc: sao tám cánh hoặc trăng lưỡi liềm.</p><main>"
            + board("", True, "Kiểu A · Mạ vàng men ngọc", "Màu cố định, cho ô công cụ và thẻ lớn")
            + board("mono", False, "Kiểu B · Nét", "Một màu, tự đổi theo giao diện đang dùng")
            + board("day", True, "Kiểu A trên nền sáng", "") + board("day mono", False, "Kiểu B trên nền sáng", "")
            + phone("", True) + phone("mono", False) + phone("day", True) + phone("day mono", False) + "</main></html>")
    with open(os.path.join(HERE, "preview.html"), "w") as f:
        f.write(html)
    with open(os.path.join(HERE, "../../lib/core/widgets/app_glyphs.dart"), "w") as f:
        f.write(dart())
    print(len(I), "icons x 2 styles")


if __name__ == "__main__":
    main()
