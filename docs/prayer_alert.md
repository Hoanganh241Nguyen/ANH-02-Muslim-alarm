# Cài đặt thông báo từng giờ cầu nguyện

Mở bằng cách chạm chuông của một giờ ở Home (`HomePrayerTimeline`). Hàng sáu
ô giờ dưới tiêu đề (5 giờ cầu nguyện và Mặt trời mọc, `AlertTime`) để đổi sang
giờ khác. Bên dưới: khung điện thoại thu nhỏ của màn adhan (chạm để xem trước)
cạnh hai nút Thông báo và Rung và thanh bốn kiểu tiếng (Im lặng, Ding, Chuông, Adhan), rồi
hàng nền hình vòm và danh sách adhan. Thẻ này giữ nguyên kích thước ở mọi giờ; nội dung cuộn
lên thì mờ dần dưới hàng giờ. Mọi thay đổi
lưu ngay và chỉ áp dụng cho giờ đó. Code: `lib/features/prayer_alert/prayer_alert_page.dart`.

## Các mục

| Mục | Lưu ở | Ghi chú |
| --- | --- | --- |
| Thông báo | box `prayer_sound_status`, `<giờ>` | Tắt = `SoundStatus.silent`, không đặt báo thức |
| Rung | cùng box, `vibrate_<giờ>` | Mặc định bật, có tiếng hay không đều dùng |
| Hình nền màn adhan | box của `OnboardingGate`, `adhan_background_<giờ>` | Không chọn riêng thì theo nền chung ở trang Themes |
| Âm thanh | `prayer_sound_status`, `sound_<giờ>` | "Không có âm thanh" = `SoundStatus.vibrate` |

- Chọn nền ở trang Themes là chọn cho **mọi** giờ: các nền riêng bị xoá.
- Nền hết hạn dùng thử thì về nền chung, rồi về nền mặc định.
- Chọn một âm thanh sẽ bật tiếng lại nếu giờ đó đang tắt tiếng.
- Mặt trời mọc: mặc định **tắt**, tiếng mặc định là một tiếng "ding". Nó không
  phải giờ cầu nguyện nên không tính vào chuỗi ngày hay "giờ tiếp theo";
  màn báo của nó không có nút "Đã cầu nguyện". Mã báo thức tận cùng bằng 5.
- Quảng cáo: native ghim dưới cùng, có shimmer khi tải
  (`PrayerScreenAds`, `ScreenAds.prayerAlert`), dùng chung ID native_home và
  banner_tool cho tới khi có ID riêng.

## Mỗi kiểu tiếng hiện gì (2026-12-13)

| Chọn | Đến giờ |
| --- | --- |
| Adhan (mọi bản ghi) | Màn adhan toàn màn hình, như trước |
| Ding | Noti thường: kêu một lần, vuốt là xoá, nút "Đánh dấu đã cầu nguyện" |
| Im lặng | Như Ding nhưng không tiếng; có rung nếu bật Rung |
| Chuông | Noti có ảnh nền của giờ đó, nhạc lặp tối đa 1 phút, nút Tắt và Nhắc lại. Hết 1 phút thì ngừng kêu, noti ở lại |

- Quy tắc ở `AlertStyle` (`PrayerReminder.kt`), phải khớp `AdhanSound.opensAdhanScreen` (N22).
- Chạm noti mở app như thường, không mở màn adhan, không hiện quảng cáo mở app.
- Ảnh và nhãn nút đi kèm kế hoạch 180 ngày (`saveAdhanPlan`), gửi lại mỗi khi đổi nền.
- Nhắc sau chỉ giữ một noti: giờ mới thay noti của giờ trước.
- Ding theo âm lượng **thông báo** và chế độ im lặng của máy; Adhan và Chuông theo âm lượng **báo thức**.
- Nút đánh dấu ghi cho đúng ngày của giờ đó, kể cả khi bấm vào sáng hôm sau. Mặt trời mọc không có nút này.
- iOS chưa đổi.

## Âm thanh

Nằm ở `assets/audio/`. Báo thức Android tự tìm theo tên file. Không đặt ở
`res/raw`: bản release có thể xoá file mà code Android không nhắc tên.

| File | Phát | Nguồn |
| --- | --- | --- |
| `noti_default.mp3` | một lần | có sẵn trong app |
| `noti_adhan_al_afassi.mp3` | lặp (4,5 giây) | có sẵn trong app, mặc định |
| `prayer_alarm_tone.mp3` | lặp (8 giây) | có sẵn trong app, nén lại từ wav |
| `adhan_aaqib_azeez.mp3` | một lần (1:27) | [Commons](https://commons.wikimedia.org/wiki/File:The_Adhan_-_Muslim_Call_to_Prayer_-_Aaqib_Azeez.mp3), CC0 |
| `adhan_prophets_mosque.mp3` | một lần (3:07) | [Freesound 33937](https://freesound.org/people/ejaz215/sounds/33937/), ejaz215, **CC BY 3.0: phải giữ tên tác giả trong danh sách**. Đã nén và giảm nhỏ dần ở cuối |
| `adhan_asim_javed.mp3` | một lần (3:15) | [nguồn](https://archive.org/details/icr-friday-prayer-1st-adhan-17th-may-2024-9th-dhul-qadah-1445-by-asim-javed), CC0, người đọc tự đăng |
| `adhan_asim_javed_short.mp3` | một lần (1:15) | [nguồn](https://archive.org/details/icr-friday-prayer-2nd-adhan-17th-may-2024-9th-dhul-qadah-1445-by-asim-javed), CC0, người đọc tự đăng |
| `adhan_moazzam_mirza.mp3` | một lần (4:08) | [nguồn](https://archive.org/details/IshaAzanByMoazzambegMirza07092013), Public domain, người đọc tự đăng |
| `adhan_babar_rashidi.mp3` | một lần (3:11) | [nguồn](https://archive.org/details/AzaanMuhammadBabarRashidi), CC0 |
| `adhan_bagustris.mp3` | một lần (3:27) | [nguồn](https://freesound.org/s/508441), CC0, người đọc tự đăng |
| `adhan_kuala_lumpur.mp3` | một lần (2:49) | [nguồn](https://archive.org/details/AzanZhurMasjidKlcc), CC0 |
| `adhan_abu_dhabi.mp3` | một lần (3:24) | [nguồn](https://freesound.org/s/331438), CC0 |
| `adhan_aswan.mp3` | một lần (2:42) | [nguồn](https://freesound.org/s/885000), **CC BY 4.0, kevp888** |
| `adhan_london.mp3` | một lần (1:57) | [nguồn](https://freesound.org/s/459704), CC0 |
| `adhan_hamtramck.mp3` | một lần (2:20) | [nguồn](https://freesound.org/s/255231), **CC BY 3.0, RJStefanski** |
| `adhan_kalkan.mp3` | một lần (1:39) | [nguồn](https://archive.org/details/aporee_58326_66903), Public domain |
| `adhan_abu_dhabi_fajr.mp3` | một lần (3:01) | [nguồn](https://freesound.org/s/331519), CC0 |
| `adhan_maldives_fajr.mp3` | một lần (4:26) | [nguồn](https://freesound.org/s/861625), **CC BY 4.0, jrosin** |
| `adhan_cirali_fajr.mp3` | một lần (3:02) | [nguồn](https://archive.org/details/aporee_37507_42944), Public domain |
| `adhan_kalkan_fajr.mp3` | một lần (4:47) | [nguồn](https://archive.org/details/aporee_58326_66906), Public domain |

File tên `adhan_*` và `noti_default` phát một lần rồi ngừng cả rung; còn lại
lặp tới khi tắt (tối đa 10 phút, riêng chuông 1 phút). Quy tắc có ở hai nơi phải khớp:
`AdhanSound.playsOnce` và `playsOnce` trong `PrayerAlarmSoundService.kt`.

15 bản thêm ngày 2026-12-13 đã cắt đúng từ câu đầu tới câu cuối, giảm ồn nhẹ, chỉnh cùng
độ to, mono 40 kbps. Đã kiểm bằng ảnh phổ là đủ 12 câu (Fajr: 14 câu); **cần nghe lại từng
bản trước khi phát hành**. Bản Fajr (`fajrOnly`) có thêm câu "cầu nguyện tốt hơn giấc ngủ"
nên chỉ hiện ở giờ Fajr. Bản CC BY phải giữ tên tác giả trong danh sách.

Thêm người đọc khác: cần file có quyền sử dụng, đặt tên `adhan_<tên>.mp3`, thêm
một dòng vào `AdhanSound` và tên hiển thị vào `PrayerAlertPage`.

## Nền mới (ảnh thật, `assets/images/adhan/`)

Tất cả từ Wikimedia Commons, đã cắt dọc và nén webp.

| File | Ảnh gốc | Giấy phép | Mở khoá |
| --- | --- | --- | --- |
| kaaba_night | File:Kaaba at night in 2024.jpg | CC0 | miễn phí |
| medina_dome | File:Close-up shot of the Green Dome at The Prophet's Mosque (Al Masjid-e-Nabawi).jpg | CC0 | miễn phí |
| istanbul_sunset | File:Günbatımı, Sultanahmet 2015-1.jpg | CC0 | miễn phí |
| nukus_river | File:Imam Ishan Mohammed Mosque in Nukus,The Republic of Karakalpakstan.jpg | CC0 | miễn phí |
| merzouga_dune | File:Climbing the Merzouga Dunes.jpg | CC0 | 300 điểm |
| suleymaniye_dusk | File:Istambul - Suleymaniye Mosque - 2026-03 - p01.jpg | CC0 | 300 điểm |
| paris_minaret | File:Minaret mosque of Paris.jpg | CC0 | 400 điểm |
| putra_rose | File:Détail d'une trompe de la coupole - Masjid Putra - Putrajaya - Malaisie.jpg | CC0 | 400 điểm |
| brunei_night | File:Omar Ali Saifuddin Mosque, BSB.JPG | Public domain | 500 điểm |
| samarkand_night | File:Registonning ichki qubbalaridan biri.jpg | CC0 | 500 điểm |
| dome_of_the_rock | File:Dôme du Rocher, Jérusalem.jpg | CC0 | miễn phí |
| alhambra_court | File:Pavillon Cour des Lions Alhambra Granada Spain.jpg | CC0 | 300 điểm |
| isfahan_shah | ảnh số 13 trong loạt "مسجد شاه اصفهان" của Mostafameraji, 2014 | CC0 | 300 điểm |
| sahara_camels | File:Sunset over the Sahara in Morocco.jpg | CC0 | 400 điểm |
| muscat_dusk | File:Sultan Qaboos Grand Mosque close up view.jpg | CC0 | 400 điểm |
| samarkand_sherdor | File:Sher-Dor Madrasa 03.jpg | CC0 | 400 điểm |
| delhi_iftar | File:Jama Masjid, Delhi 5.jpg | CC0 | 500 điểm |
| bukhara_kalan | File:Kalan Minaret 03.jpg | CC0 | 600 điểm |

Tám ảnh cuối thay các nền từng dùng chung với theme (2026-12-13). Ai đã chọn, đã mua hay đang
dùng thử nền cũ thì được chuyển sang ảnh thay thế (`AdhanBackground.renamed`); "Theo giao
diện" về nền mặc định.

Nền khoá cũng mở được bằng quảng cáo thưởng (dùng thử) hoặc Premium.

## Ca kiểm thử

Tự động (`test/features/prayer_alert/`):

| Số | Kiểm gì |
| --- | --- |
| N1 | Chưa đổi gì: adhan mặc định, có rung |
| N2 | Lựa chọn riêng từng giờ, còn nguyên sau khi mở lại app |
| N3 | Chọn âm thanh thì bật tiếng; tắt tiếng vẫn nhớ âm thanh cũ |
| N4 | Báo thức Android và kế hoạch 180 ngày mang đúng âm thanh, rung từng giờ |
| N5 | Đủ file âm thanh, ảnh; ảnh nào cũng miễn phí hoặc có giá |
| N6 | Nền riêng một giờ; chọn ở Themes đổi mọi giờ |
| N7 | Nền hết hạn dùng thử thì về mặc định |
| N8 | Công tắc và âm thanh chỉ đổi giờ đang mở; tắt thì phần dưới không bấm được |
| N9 | Đổi qua đủ sáu giờ bằng hàng ô |
| N10 | Chạm chuông ở Home mở đúng giờ, không tự đổi cài đặt |
| N11 | Chữ to trên máy hẹp không tràn |
| N12 | Mặt trời mọc tắt sẵn; bật thì đặt báo thức và kế hoạch, tắt thì huỷ, nhớ sau khi mở lại |
| N13 | Nút Adhan trên thẻ trở về bản adhan đã chọn trước đó |
| N14 | Thẻ giữ nguyên kích thước ở mọi giờ, bật hay tắt |
| N15 | Nền cũ của theme đổi sang ảnh thay thế, giữ quyền đã mua và dùng thử |
| N16 | Bản adhan Fajr chỉ hiện ở giờ Fajr |
| N19 | Mặt trời mọc đứng giữa Fajr và Dhuhr ở Home, chạm mở cài đặt riêng, không đánh dấu cầu nguyện được |
| N17 | Icon từng giờ ở Home đổi theo cài đặt: tắt, rung, im lặng, ding, chuông, adhan; chấm vàng = có rung kèm tiếng |
| N18 | Bấm Adhan trên thẻ hoặc chọn một bản trong danh sách thì phát nghe thử ngay, bấm lại thì dừng |
| N20 | Chỉ Adhan mở được xem trước màn adhan; Ding, Im lặng ẩn phần chọn nền, Chuông vẫn có |
| N21 | Android nhận đúng ảnh từng giờ, gửi lại khi đổi nền, kèm nhãn "đã cầu nguyện" |
| N22 | Dart và Android thống nhất âm thanh nào mở màn adhan |

## Báo đúng phút (2026-12-13)

Lỗi: Fajr 05:06 tới 05:14 mới báo. App chỉ có `SCHEDULE_EXACT_ALARM`, mặc định tắt từ Android 14,
nên hệ thống cho phép trễ tới 1 giờ. Sửa: thêm `USE_EXACT_ALARM` (Android 13+, tự cấp khi cài);
Android 12 vẫn dùng `SCHEDULE_EXACT_ALARM`. **Phải khai báo trong Play Console** (App content >
Exact alarm: app báo thức). Kiểm tra: `adb shell dumpsys alarm`, dòng `FIRE_ALARM` phải có `window=0`.

### Màn Khắc phục sự cố

Mở từ Cài đặt (`TroubleshootPage`). `AlarmHealth` kiểm 7 mục: adhan đang bật (chỉ là sự cố khi tắt
cả 5 giờ), có giờ cầu nguyện, quyền thông báo, báo thức chính xác, toàn màn hình, hiện trên app
khác, tối ưu pin. iOS chỉ có 3 mục đầu. Số sự cố hiện màu đỏ (`IssueBadge`) ở icon Cài đặt trên
Home và ở dòng này trong Cài đặt; kiểm lại mỗi lần quay về app. Màn này không có quảng cáo.

Thử tay trên máy thật:

1. Đặt Fajr = "Thánh đường Nhà Tiên tri", nền Kaaba; đến giờ phải đúng cả hai,
   giờ khác không đổi. Thử cả khi app đã bị tắt và sau khi khởi động lại máy.
2. Tắt rung, để tiếng: có tiếng, máy không rung lần nào.
3. "Không có âm thanh" + rung tắt: chỉ có noti, im lặng hoàn toàn, không mở màn adhan.
   Ding: kêu một lần. Chuông: có ảnh, Tắt và Nhắc lại chạy đúng, tự ngừng sau 1 phút.
   Thử cả khi khoá màn hình và khi app đã bị tắt.
4. Bản ghi đầy đủ phát hết thì ngừng, không lặp, không rung tiếp.
5. Nghe thử rồi về màn hình chính: tiếng phải ngừng.
6. Bản release: âm thanh mới vẫn phát được.
7. Bật Mặt trời mọc: báo đúng lúc mặt trời mọc, không có nút "Đã cầu nguyện".
8. Quảng cáo native hiện shimmer rồi tới quảng cáo, không che nội dung.
