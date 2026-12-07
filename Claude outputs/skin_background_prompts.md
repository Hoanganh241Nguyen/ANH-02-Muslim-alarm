# Prompt ChatGPT vẽ ảnh nền cho 8 skin (Quran Pro)

Cách dùng: dán **khối STYLE CHUNG** trước, rồi dán prompt của từng skin (mỗi lần 1 ảnh).
Nên làm trong cùng 1 cuộc chat để cả bộ cùng phong cách. Nếu ảnh nào lệch tông, nhắn thêm:
"Keep the same style as the previous images, only change the palette and motif."

Lưu ảnh tải về rồi gửi lại cho Claude, đặt tên đúng như cột **file** (Claude sẽ nén sang webp
và gắn vào app).

| Cấp | Skin | file |
|---|---|---|
| 1 | Ngọc Lục Bảo (mặc định) | bg_emerald.png |
| 2 | Hoàng Hôn Sa Mạc | bg_desert.png |
| 3 | Đêm Medina | bg_medina.png |
| 4 | Hồng Ngọc Andalus | bg_andalus.png |
| 5 | Gạch Men Isfahan | bg_isfahan.png |
| 6 | Thạch Anh Tím | bg_amethyst.png |
| 7 | Hắc Kim | bg_onyx_gold.png |
| 8 | Đêm Ramadan | bg_ramadan.png |

---

## STYLE CHUNG (dán 1 lần ở đầu)

```
I am designing a set of 8 premium background wallpapers for an Islamic mobile app
(Quran, prayer times, tasbih). They will sit BEHIND the app's UI, so follow these rules
for every image I ask for:

- Portrait 9:19.5 phone wallpaper, 1080 x 2340 px, full bleed, no border, no mockup, no phone frame.
- Dark, rich and elegant. Painterly-digital, soft volumetric light, fine detail, subtle film grain.
- The TOP 70% must stay calm and dark with low contrast: only a very faint geometric
  Islamic pattern (girih / arabesque) at 5-10% opacity, so white text and cards stay readable.
- All the decorative focus sits in the BOTTOM 20-25% of the image (a scene or ornament),
  fading softly into the dark area above it.
- Absolutely NO text, NO letters, NO Arabic calligraphy, NO numbers, NO logos, NO people,
  NO faces, NO animals. Mosques only as distant silhouettes or architecture details.
- No busy elements in the top 12% (status bar and title area) and none in the exact centre.
- Each image gets its own palette (given per image). Gold details should look like real
  brushed metal with gentle glow, never neon.
- Ascending luxury: image 1 is the simplest, image 8 is the most ornate and magical.
Reply with just the image.
```

---

## 1. Ngọc Lục Bảo — bg_emerald.png (mặc định, đơn giản nhất)

```
Image 1 of 8, "Emerald". Palette: background #031F1C to #0E4A40, accent soft gold #ECC96B.
Deep emerald gradient, a barely visible eight-pointed-star girih pattern across the top.
Bottom: gentle flowing silk-like waves in darker emerald with thin gold edge lines,
and a small open Quran on a carved wooden rehal stand in the bottom-right corner,
softly lit. Minimal and calm.
```

## 2. Hoàng Hôn Sa Mạc — bg_desert.png

```
Image 2 of 8, "Desert Dusk". Palette: background #1A100B to #3A2116, accent amber #F2A65A,
text-safe cream highlights #FFF4EA.
Warm dusky brown sky fading to near-black at the top, a few faint stars.
Bottom: layered sand dunes in silhouette with a low glowing amber sun half hidden behind them,
a tiny distant caravanserai or small domed silhouette on one dune, soft heat haze.
Faint arabesque pattern in the sky at 5% opacity.
```

## 3. Đêm Medina — bg_medina.png

```
Image 3 of 8, "Medina Night". Palette: background #070C22 to #16204F, accent pale gold #E6C877.
Midnight indigo sky with a delicate field of small stars and a thin glowing crescent moon
in the upper-right (small, not touching the top 12%).
Bottom: a distant silhouette of a city with green-dome style domes and slender minarets
(generic, not a recognisable real building), warm tiny window lights, soft mist.
```

## 4. Hồng Ngọc Andalus — bg_andalus.png

```
Image 4 of 8, "Andalus Ruby". Palette: background #1C060C to #44111F, accent rose gold #E8B86D.
Deep burgundy, velvet-like darkness at the top with a faint Moorish star pattern.
Bottom: a row of Andalusian horseshoe arches with red-and-cream striped voussoirs,
carved stucco details, warm rose-gold light glowing from behind the arches,
a reflecting pool catching the light. Romantic, palatial.
```

## 5. Gạch Men Isfahan — bg_isfahan.png

```
Image 5 of 8, "Isfahan Tiles". Palette: background #03222A to #0A4250, accent turquoise #6ED9D1,
secondary gold #D9B66A.
Dark teal top with very faint turquoise tilework pattern.
Bottom: the curved lower part of a Persian iwan / muqarnas portal covered in intricate
turquoise, cobalt and white glazed tiles with eight-pointed stars, lit by soft golden light,
the tiles fading into darkness as they rise. Rich ceramic texture.
```

## 6. Thạch Anh Tím — bg_amethyst.png

```
Image 6 of 8, "Amethyst". Palette: background #12081F to #3B2063, accent lavender #D9B8FF,
secondary gold #E2C27A.
Violet night with a soft radial glow near the upper middle and a faint interlaced-circle
arabesque pattern.
Bottom: an ornate pierced metal mashrabiya screen and a few raw amethyst crystal clusters
glowing softly from within, gold filigree accents, tiny floating light particles.
Mystical and luxurious.
```

## 7. Hắc Kim — bg_onyx_gold.png

```
Image 7 of 8, "Onyx & Gold". Palette: background #070605 to #1A160D, accent pure gold #D4AF37.
Jet-black polished onyx surface with a fine embossed gold diamond lattice at 8% opacity.
A thin double gold frame line running around the whole image, 24 px from the edges,
with small ornamental corners.
Bottom: a lavish gold arabesque ornament band (repoussé metalwork, engraved floral and
geometric motifs) across the full width, with reflections on the black stone. Ultra premium.
```

## 8. Đêm Ramadan — bg_ramadan.png (đẹp nhất)

```
Image 8 of 8, "Ramadan Night" — the most magical of the set.
Palette: background #050B1C to #0B1A3E, accent warm gold #F4D27A.
Royal-blue night sky with stars and a glowing crescent moon on the right side.
Three ornate brass fanous lanterns hang on thin chains from the very top on the left and right
edges (never in the centre), glowing warmly with patterned light spilling out.
Bottom: a grand mosque silhouette with a large central dome and two minarets, gold rim light,
soft mist and tiny floating golden sparkles. Faint girih pattern in the sky at 5% opacity.
Festive, serene, breathtaking.
```

---

### Tuỳ chọn: ảnh xem trước nhỏ cho màn chọn skin
Không bắt buộc. Claude sẽ tự cắt ảnh nền thành thumbnail, nên không cần làm thêm.
