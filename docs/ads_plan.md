# Kịch bản Ads – Quran Pro / Muslim Alarm (H01)

> Mục tiêu: kiếm tiền từ ads nhưng **không làm user bỏ app**. App này sống nhờ báo giờ cầu nguyện: user giữ app vì báo thức đúng giờ, nên mọi ad làm hỏng báo thức, cấp quyền hay giây phút cầu nguyện đều đổi ra lượt gỡ app.
>
> Viết ngày 2026-12-05, dựa trên code nhánh `feature/offline-features-and-widgets` (`lib/core/ads/*`, `lib/core/services/remote_config_service.dart`). Tài liệu này **chưa sửa code**.

---

## 0. Hiện trạng trong code (đọc trước khi làm)

| Thành phần | Trạng thái |
|---|---|
| SDK | `google_mobile_ads ^8`, `firebase_remote_config ^6`, IAP `remove_ads` tắt ads (`AdsService.enabled = false`) |
| Remote Config | `RemoteConfigService` có ~32 key bool `*_on_off`, **mặc định tất cả `false`**, fetch 12h, chờ tối đa 3s lúc mở app |
| Debug | `kDebugMode` ép **bật mọi ad** (test id), bỏ qua Remote Config |
| App Open | `AppAds`: hiện khi quay lại app sau ≥30s ở nền, bỏ qua phiên đầu (`app_open_count <= 1`). **Chưa có cooldown giữa 2 lần, chưa có giới hạn/ngày** |
| Native fullscreen sau splash | `SplashPage`: từ lần mở thứ 2 (`native_fullscreen_min_open_count`), chỉ sau onboarding, cần `native_fullscreen_on_off` |
| Banner | Splash, Home (`MainPage`), mọi `ToolPage` (Qibla/Quran/Tasbih dùng chung unit Home), Lịch Hồi giáo |
| Native | Onboarding ngôn ngữ (language1/2), danh sách Surah, chi tiết Surah, 99 Names |
| Rewarded | Mở thử skin (`SkinPage`), x2 hasanat sau khi tick cầu nguyện (`PrayerDonePopup`) |
| Interstitial | `loadInterstitial()` chạy lúc init nhưng **không có chỗ nào gọi `showInterstitial()`** |
| Màn báo thức | `PrayerAlarmActivity` / `alarmMain` / `PrayerAlarmScreen`: **không có ad** ✅ (giữ nguyên) |

### Lỗi/rủi ro phát hiện khi đọc code

| # | Vấn đề | Hậu quả | Đề xuất |
|---|---|---|---|
| 1 | `AdUnitIds.rewarded` trả `''` ở bản release | Rewarded **không bao giờ load trên store**: nút "xem ad mở skin" và "x2 hasanat" luôn báo "ad chưa sẵn sàng" | Tạo unit rewarded trên AdMob và điền vào (xem mục 3) |
| 2 | Interstitial được load nhưng không bao giờ show | Tốn request, tụt show-rate/match-rate trên AdMob | Chỉ load khi có placement thật (mục 2.3) |
| 3 | `native` của `pray` dùng `…/9085979067`, trùng unit **banner** message/noti/calendar | Unit AdMob gắn với 1 format → request native trên unit banner sẽ fail | Tách unit riêng |
| 4 | `quranCollap` / `quranDetailCollap` / `quranDetailList`: banner và native dùng chung `…/1931357863` | Một trong hai format chắc chắn fail | Tách unit riêng |
| 5 | Nhiều placement chung 1 unit (banner message/noti/calendar; native location1/2/country; banner Home cho cả ToolPage) | Không đọc được eCPM theo từng màn, không tối ưu floor được | Mỗi placement 1 unit (mục 3) |
| 6 | App Open có thể bật lên ngay khi user bấm **notification giờ cầu nguyện** để mở app (app ở nền > 30s) | User đang vội xem giờ / tắt adhan mà bị ad full màn → lý do gỡ app số 1 | Chặn App Open khi mở từ notification/alarm (mục 1, R3) |

---

## 1. Quy tắc chống churn (áp dụng cho mọi ad full màn hình)

"Ad full màn" = App Open, Interstitial, Native fullscreen, Rewarded (rewarded luôn do user chủ động bấm nên không bị chặn bởi R1–R2).

| Mã | Quy tắc | Remote key điều khiển |
|---|---|---|
| R1 | **Phiên đầu + 24h đầu sau cài: không ad full màn.** Chỉ banner và native nhỏ. | `fullscreen_free_hours_after_install`, `fullscreen_min_open_count` |
| R2 | **Chưa cấp xong quyền thì không ad full màn**: POST_NOTIFICATIONS + SCHEDULE_EXACT_ALARM (+ vị trí, nếu bật). User chưa cấp quyền nghĩa là báo thức chưa chạy, nên nếu thêm ad sẽ gỡ app trước khi kịp thấy giá trị. | `fullscreen_require_permissions` |
| R3 | **Mở app từ báo thức/notification cầu nguyện** (adhan, nhắc nhở, snooze, widget) thì cả phiên đó không có App Open/Interstitial. | `fullscreen_skip_from_notification` |
| R4 | **Vùng yên lặng quanh giờ cầu nguyện**: trong ±N phút quanh mỗi giờ cầu nguyện không có ad full màn (lúc đó user mở app để xem giờ, hướng Qibla, rồi đi cầu nguyện). | `fullscreen_quiet_minutes_around_prayer` |
| R5 | **Tuyệt đối không ad** trên: màn báo thức/adhan, lúc tắt/snooze báo thức, màn cấp quyền, dialog pin (battery), widget prompt, shop/IAP, lúc đang hiện dialog hệ thống. | (cứng trong code) |
| R6 | Không chen interstitial lúc **đang phát audio Quran** hoặc **đang đếm tasbih**. Chỉ hiện ở điểm chuyển màn (thoát ra). | (cứng trong code) |
| R7 | **Giới hạn mỗi ngày** cho tổng ad full màn (cộng mọi loại trừ rewarded) và giới hạn từng loại. | `fullscreen_max_per_day`, `inter_inapp_max_per_day`, `app_open_max_per_day` |
| R8 | **Cooldown chung** giữa 2 ad full màn bất kỳ (kể cả App Open ngay sau interstitial). Sau khi xem rewarded cũng tính cooldown. | `fullscreen_global_cooldown_seconds` |
| R9 | **User quay lại sau thời gian dài** (≥ N ngày không mở) thì phiên đó miễn ad full màn, chào lại user cho nhẹ nhàng. | `comeback_grace_days` |
| R10 | **User có dấu hiệu sắp bỏ** (báo thức bị tắt hết / thu hồi quyền / tắt notification) thì tự hạ xuống chỉ còn banner cho tới khi quyền được bật lại. | `fullscreen_require_permissions` (dùng chung) |
| R11 | **User xem nhiều ad** (≥ N ad full màn/ngày, hoặc ≥ N ngày liên tục) thì gợi ý mua `remove_ads` (tối đa 1 lần/3 ngày, không chặn). | `iap_offer_after_fullscreen_ads`, `iap_offer_cooldown_days` |
| R12 | Có **kill-switch tổng** để tắt mọi ad nếu rating tụt/crash. | `ads_global_on_off` |

### Lộ trình theo vòng đời user

| Giai đoạn | Điều kiện | Ad được phép |
|---|---|---|
| P0 – Cài đặt | Phiên 1 (onboarding) | Banner splash, native ngôn ngữ (language1/2). **Không** full màn, không hỏi rewarded. |
| P1 – Làm quen | Phiên 2–3 **hoặc** < 24h | + Banner Home/Tool, native trong danh sách (Surah, 99 Names). Vẫn không full màn. |
| P2 – Thường xuyên | ≥ `fullscreen_min_open_count` phiên **và** ≥ 24h **và** quyền đủ | + App Open khi quay lại, native fullscreen sau splash, interstitial in-app (có cap). |
| P3 – Trung thành | ≥ 7 ngày dùng, nhiều ad/ngày | Giữ P2, bật gợi ý `remove_ads` (R11); cân nhắc giảm cap qua Remote Config nếu retention D30 tụt. |

---

## 2. Kịch bản theo từng màn hình

Ký hiệu: ✅ có ad · ⛔ cấm ad · ➕ đề xuất mới.

### 2.1 Splash (`SplashPage`)

| Ad | Khi nào | Tần suất / điều kiện | Ghi chú |
|---|---|---|---|
| ✅ Banner splash | Mọi lần mở (cold start) | Tối đa giữ splash `splash_max_duration_ms` (khuyên ≤ 4000ms); ad không load được thì đi tiếp ngay | Đang có. Không bắt user chờ ad lâu |
| ✅ Native fullscreen sau splash | Cold start, giai đoạn P2 | `native_fullscreen_min_open_count` (mặc định 2), tính vào R7/R8, bỏ qua nếu R3 (mở từ notification) | Đang có. Nút đóng phải hiện sau ≤ 3s |
| ⛔ | Cold start do **bấm notification/alarm** | – | R3: vào thẳng Home |

### 2.2 Onboarding (ngôn ngữ → tính năng → quyền → setup)

| Bước | Ad | Ghi chú |
|---|---|---|
| Ngôn ngữ | ✅ Native small (language1 / language2 khi đổi lựa chọn) | Đang có. Native nằm dưới danh sách, không che nút |
| Tính năng | Không | Giữ sạch để user hiểu giá trị |
| **Quyền** | ⛔ | R2/R5. Đây là bước quyết định báo thức có chạy hay không |
| Setup / vào app | ⛔ full màn | Không interstitial khi bấm "Bắt đầu" |

### 2.3 Home (`MainPage` / `HomePage`)

| Ad | Khi nào | Tần suất | Ghi chú |
|---|---|---|---|
| ✅ Banner Home (đáy) | Luôn | – | Đang có |
| ➕ Native Home (giữa timeline và toolkit) | P1+ | 1 slot, không đặt sát nút giờ cầu nguyện | key `native_home_on_off` đã có nhưng chưa dùng |
| ✅ App Open khi quay lại | P2, nền ≥ `app_open_min_background_seconds` | Cooldown `app_open_cooldown_seconds`, ≤ `app_open_max_per_day`, R3/R4/R8 | Đang có, cần thêm cooldown + cap/ngày |
| ⛔ | Dialog pin, widget prompt, holy message, prompt quyền | – | R5. Không xếp chồng ad với dialog |

### 2.4 Công cụ (`ToolPage`: Qibla, Quran, Tasbih) và tính năng phụ

**Interstitial in-app**, tính năng mới (hiện chưa có chỗ show):

- Trigger: khi user **thoát** một màn công cụ/tính năng về Home (back), không phải lúc mở. User đã xong việc nên ít khó chịu hơn.
- Đếm hành động: cứ mỗi `inter_inapp_every_n_actions` lần thoát (khuyên 3) mới xét show một lần.
- Điều kiện: P2 + R3/R4/R7/R8 + không đang phát audio (R6).
- Cap: `inter_inapp_max_per_session` (2), `inter_inapp_max_per_day` (6), cooldown `inter_inapp_cooldown_seconds` (90s).
- Ad chưa load xong thì **bỏ qua, không chờ**.

| Màn | Banner | Native | Interstitial khi thoát | Cấm |
|---|---|---|---|---|
| Qibla | ✅ banner riêng `banner_qibla` | – | ✅ (tính vào bộ đếm) | ⛔ không che la bàn lúc calibrate |
| Quran – danh sách Surah | ✅ | ✅ native list (đang có) | ✅ | |
| Quran – đọc Surah | ✅ | ✅ native giữa danh sách ayah (đang có) | ✅ chỉ khi audio đã dừng | ⛔ lúc đang phát audio / auto-play |
| Tasbih | ✅ | – | ✅ chỉ khi thoát | ⛔ trong lúc đếm, lúc đạt mục tiêu (popup) |
| 99 Names | – | ✅ native (đang có) | ✅ | |
| Lịch Hồi giáo | ✅ (đang có) | – | ✅ | |
| Azkar, Ramadan, Khatm, Zakat, Guide, Qada | ➕ banner chung `banner_feature` | – | ✅ | ⛔ trong lúc đọc azkar có bộ đếm |
| Prayer tracker | – | – | ⛔ | Gắn với cầu nguyện, chỉ có rewarded do user chủ động |
| Cài đặt báo thức / `PrayerAlarmPage` | – | ➕ native nhỏ cuối trang (`native_noti_setting_on_off`) | ⛔ | ⛔ không ad khi đang test adhan / chọn âm |

### 2.5 Rewarded (user chủ động bấm)

| Placement | Phần thưởng | Quy tắc |
|---|---|---|
| `rewarded_skin` – Skin/theme | Dùng thử skin premium `rewarded_skin_trial_hours` giờ | Đang có UI. **Cần unit release** (lỗi #1). Không giới hạn chặt, tối đa `rewarded_max_per_day` |
| `rewarded_prayer_x2` – sau khi tick cầu nguyện | x2 hasanat | Đang có. Chỉ hiện nút khi ad đã load; popup không tự đóng khi đang mời xem ad (đang làm đúng) |
| ➕ `rewarded_adhan_voice` | Mở khóa giọng adhan khác trong 24h | Tùy chọn, khi có thêm file adhan |

Sau rewarded vẫn tính cooldown R8 để không có App Open/Interstitial ngay sau đó.

### 2.6 Vùng cấm tuyệt đối (code không được gắn ad)

| Vị trí | Lý do |
|---|---|
| `PrayerAlarmActivity`, entrypoint `alarmMain`, `PrayerAlarmScreen` | Màn adhan trên lock screen. Ad ở đây có thể vi phạm policy AdMob (ad trên lock screen) và làm hỏng luồng tắt báo thức |
| Lúc bấm Tắt/Snooze, notification full-screen-intent, notice "đã hết 60s" | Luồng báo thức native, đã test kỹ |
| Màn cấp quyền (onboarding + prompt trong MainPage), dialog tối ưu pin, overlay | Báo thức phụ thuộc quyền |
| Shop / màn mua `remove_ads` | Policy + UX |
| Widget màn hình chính | Không được phép theo policy |
| Khi `AdsService.enabled == false` (đã mua) | – |

---

## 3. Danh sách Ads key (ad unit)

Quy ước tên key: `<format>_<màn>`. Cột *Release ID hiện tại* lấy từ `ad_unit_ids.dart`. Ô **CẦN TẠO** nghĩa là phải tạo unit mới trên AdMob (app `ca-app-pub-7446948853711764~7609845247`), vì hiện chưa có hoặc đang dùng chung/sai format.

### Test ID của Google (Android)

| Format | Test ad unit ID |
|---|---|
| App Open | `ca-app-pub-3940256099942544/9257395921` |
| Banner (adaptive) | `ca-app-pub-3940256099942544/9214589741` |
| Banner (fixed 320x50) | `ca-app-pub-3940256099942544/6300978111` |
| Interstitial | `ca-app-pub-3940256099942544/1033173712` |
| Rewarded | `ca-app-pub-3940256099942544/5224354917` |
| Rewarded Interstitial | `ca-app-pub-3940256099942544/5354046379` |
| Native | `ca-app-pub-3940256099942544/2247696110` |
| Native video | `ca-app-pub-3940256099942544/1044960115` |

### Bảng placement

| Ads key | Format | Màn / vị trí | Release ID hiện tại | Test ID | Ghi chú |
|---|---|---|---|---|---|
| `app_open_resume` | App Open | Quay lại app | `…/9784817219` | `…/9257395921` | Giữ |
| `banner_splash` | Banner | Splash | `…/5852434697` | `…/6300978111` | Giữ |
| `native_fullscreen_splash` | Native (fullscreen) | Sau splash | `…/7809390563` | `…/2247696110` | Giữ |
| `native_language_1` | Native small | Onboarding ngôn ngữ | `…/2610746576` | `…/2247696110` | Giữ |
| `native_language_2` | Native small | Onboarding, sau khi đổi ngôn ngữ | `…/4156209641` | `…/2247696110` | Giữ |
| `banner_home` | Banner | Home | `…/3013339391` | `…/6300978111` | Giữ, **chỉ dùng cho Home** |
| `native_home` | Native high | Home (giữa trang) | `…/6309320648` | `…/2247696110` | Có ID, chưa gắn UI |
| `banner_qibla` | Banner | ToolPage Qibla | `…/5849441637` | `…/6300978111` | Đang có ID nhưng ToolPage lại dùng `banner_home` → đổi |
| `banner_quran` | Banner | ToolPage Quran + đọc Surah | `…/1931357863` | `…/6300978111` | Đổi: chỉ giữ unit này cho banner |
| `banner_tasbih` | Banner | ToolPage Tasbih | `…/8005545698` | `…/6300978111` | Đang có ID nhưng ToolPage dùng `banner_home` → đổi |
| `banner_calendar` | Banner | Lịch Hồi giáo | `…/9085979067` (chung) | `…/6300978111` | **CẦN TẠO** unit riêng |
| `banner_feature` | Banner | Azkar/Ramadan/Khatm/Zakat/Guide/Qada | – | `…/6300978111` | **CẦN TẠO** |
| `native_quran_list` | Native small | Danh sách Surah | `…/9618276199` | `…/2247696110` | Giữ |
| `native_quran_detail` | Native small | Trong chi tiết Surah | `…/1931357863` (trùng banner) | `…/2247696110` | **CẦN TẠO** (lỗi #4) |
| `native_99_names` | Native high | 99 Names | `…/1908200679` | `…/2247696110` | Giữ |
| `native_bookmark` | Native high | Bookmark | `…/5679031189` | `…/2247696110` | Giữ (chưa thấy gắn UI) |
| `native_alarm_setting` | Native high | Cuối trang cài đặt báo thức | `…/7430830624` (`noti`) | `…/2247696110` | Giữ, đổi tên cho rõ |
| `native_pray` | Native high | (dự phòng, chưa gắn) | `…/9085979067` (trùng banner) | `…/2247696110` | **CẦN TẠO** hoặc xóa (lỗi #3) |
| `native_location` | Native | Chọn vị trí/quốc gia | `…/4879978716` (chung 3 slot) | `…/2247696110` | Giữ 1 unit nếu chỉ còn 1 màn |
| `inter_inapp` | Interstitial | Thoát công cụ về Home | `…/5114944466` | `…/1033173712` | Giữ, gắn trigger mục 2.4 |
| `inter_inapp_high` | Interstitial (floor cao) | Dùng trước `inter_inapp` (waterfall 2 tầng) | `…/4456468918` | `…/1033173712` | Load high trước, fail thì normal |
| `rewarded_skin` | Rewarded | Skin/theme | **trống** | `…/5224354917` | **CẦN TẠO** (lỗi #1) |
| `rewarded_prayer_x2` | Rewarded | Popup sau khi tick cầu nguyện | **trống** | `…/5224354917` | **CẦN TẠO** (tách khỏi skin để đo riêng) |

---

## 4. Danh sách Remote key (Firebase Remote Config)

### 4.1 Key đã có trong code (giữ tên, chỉ đề xuất giá trị trên console)

Mặc định trong code đều `false`. Cột *Console khuyên* là giá trị đặt trên Firebase cho bản production.

| Key | Kiểu | Default code | Console khuyên | Ý nghĩa |
|---|---|---|---|---|
| `ads_open_app` | bool | false | true | Bật App Open |
| `native_fullscreen_on_off` | bool | false | true | Bật native fullscreen sau splash (thay `ads_inter_splash`, khoá cũ không còn dùng) |
| `ads_inter_inapp` | bool | false | true (sau khi có trigger) | Bật interstitial in-app |
| `ads_rewarded` | bool | true | true | Bật rewarded (mở thử skin/chuỗi hạt, x2 hasanat) |
| `banner_splash_on_off` | bool | false | true | Banner splash |
| `banner_home_on_off` | bool | false | true | Banner Home (+ ToolPage hiện tại) |
| `banner_qibla_on_off` | bool | false | true | Banner Qibla |
| `banner_tasbih_on_off` | bool | false | true | Banner Tasbih |
| `banner_quran_collap_on_off` | bool | false | true | Banner Quran |
| `banner_quran_detail_collap_on_off` | bool | false | true | Banner đọc Surah |
| `banner_calendar_on_off` | bool | false | true | Banner Lịch |
| `banner_pray_on_off` / `banner_message_on_off` / `banner_noti_on_off` | bool | false | false | Chưa gắn UI, để tắt |
| `native_fullscreen_on_off` | bool | false | true | Native fullscreen sau splash |
| `native_language_1_on_off` / `native_language_2_on_off` | bool | false | true | Native onboarding ngôn ngữ |
| `native_quran_list_on_off` | bool | false | true | Native danh sách Surah |
| `native_quran_detail_list_on_off` | bool | false | true | Native trong Surah |
| `native_99_names_on_off` | bool | false | true | Native 99 Names |
| `native_home_on_off` | bool | false | false → true khi gắn UI | Native giữa Home |
| `native_noti_setting_on_off` | bool | false | true khi gắn UI | Native cài đặt báo thức |
| `native_splash_on_off`, `native_noti_on_off`, `native_location_*`, `native_country_on_off`, `native_bookmark_on_off`, `native_quran_collap_on_off`, `native_quran_detail_collap_on_off`, `native_tasbih_on_off`, `native_qibla_on_off` | bool | false | false | Chưa gắn UI / dự phòng |

### 4.2 Key mới đề xuất (tần suất, cooldown, chống churn)

Default trong code phải là **giá trị an toàn** (ít ad), vì lần mở đầu tiên thường chưa fetch kịp Remote Config.

| Key | Kiểu | Default | Ý nghĩa |
|---|---|---|---|
| `ads_global_on_off` | bool | true | Kill-switch tổng (R12). false thì tắt mọi ad |
| `fullscreen_min_open_count` | int | 3 | Số lần mở app tối thiểu trước ad full màn đầu tiên (R1) |
| `fullscreen_free_hours_after_install` | int | 24 | Số giờ sau cài đặt không có ad full màn (R1) |
| `fullscreen_require_permissions` | bool | true | Chặn ad full màn khi thiếu quyền notification/exact alarm (R2, R10) |
| `fullscreen_skip_from_notification` | bool | true | Phiên mở từ notification/alarm/widget thì không có App Open/Inter (R3) |
| `fullscreen_quiet_minutes_around_prayer` | int | 10 | ±N phút quanh giờ cầu nguyện không ad full màn; 0 = tắt (R4) |
| `fullscreen_max_per_day` | int | 8 | Tổng ad full màn/ngày, không tính rewarded (R7) |
| `fullscreen_global_cooldown_seconds` | int | 60 | Khoảng cách tối thiểu giữa 2 ad full màn bất kỳ (R8) |
| `comeback_grace_days` | int | 3 | Không mở app ≥ N ngày thì phiên quay lại miễn ad full màn; 0 = tắt (R9) |
| `app_open_min_background_seconds` | int | 30 | Thời gian ở nền tối thiểu (đang cứng 30s trong `AppAds`) |
| `app_open_cooldown_seconds` | int | 180 | Cooldown giữa 2 App Open |
| `app_open_max_per_day` | int | 4 | Số App Open tối đa/ngày |
| `native_fullscreen_min_open_count` | int | 2 | Lần mở thứ mấy bắt đầu native fullscreen sau splash (không bao giờ trong luồng onboarding) |
| `native_fullscreen_max_per_day` | int | 2 | Native fullscreen sau splash tối đa/ngày |
| `native_fullscreen_load_timeout_ms` | int | 4000 | Chờ tải tối đa; quá thì bỏ, không bật lên muộn đè Home |
| `native_fullscreen_close_delay_ms` | int | 2000 | Nút đóng hiện sau bấy nhiêu ms kể từ khi ad lên |
| `inter_inapp_every_n_actions` | int | 3 | Cứ N lần thoát công cụ thì xét show interstitial 1 lần |
| `inter_inapp_cooldown_seconds` | int | 90 | Cooldown giữa 2 interstitial |
| `inter_inapp_max_per_session` | int | 2 | Interstitial tối đa/phiên |
| `inter_inapp_max_per_day` | int | 6 | Interstitial tối đa/ngày |
| `inter_inapp_use_high_floor` | bool | true | Load `inter_inapp_high` trước, fail thì `inter_inapp` |
| `splash_max_duration_ms` | int | 4000 | Thời gian giữ splash tối đa để chờ banner |
| `native_fullscreen_close_delay_ms` | int | 2000 | Bao lâu mới hiện nút đóng trên native fullscreen |
| `rewarded_skin_on_off` | bool | true | Bật rewarded mở skin (con của `ads_rewarded`) |
| `rewarded_prayer_x2_on_off` | bool | true | Bật rewarded x2 hasanat |
| `rewarded_skin_trial_hours` | int | 24 | Số giờ dùng thử skin sau khi xem rewarded |
| `rewarded_max_per_day` | int | 10 | Giới hạn rewarded/ngày (chống spam, bảo vệ eCPM) |
| `iap_offer_after_fullscreen_ads` | int | 5 | Sau N ad full màn trong ngày thì gợi ý mua `remove_ads`; 0 = tắt (R11) |
| `iap_offer_cooldown_days` | int | 3 | Khoảng cách giữa 2 lần gợi ý `remove_ads` |
| `banner_tool_on_off` | bool | true | Tách banner ToolPage khỏi `banner_home_on_off` |
| `banner_feature_on_off` | bool | false | Banner cho Azkar/Ramadan/Khatm/Zakat/Guide/Qada |

### 4.3 Gợi ý A/B test bằng Remote Config

| Test | Biến thể | Đo |
|---|---|---|
| Ad full màn đầu tiên | `fullscreen_min_open_count` = 3 vs 5 | Retention D1/D7, uninstall D3, ARPDAU |
| Mật độ interstitial | `inter_inapp_every_n_actions` = 2 vs 3 vs 4 | Session length, D7, ARPDAU |
| Vùng yên lặng | `fullscreen_quiet_minutes_around_prayer` = 0 vs 10 vs 20 | Rating, D7 |
| App Open | `app_open_max_per_day` = 2 vs 4 | D7, ARPDAU |

Ngưỡng dừng: một biến thể làm **D7 retention giảm > 2 điểm** hoặc **uninstall D3 tăng > 10%** thì rollback dù ARPDAU cao hơn.

---

## 5. Việc cần làm khi triển khai (thứ tự ưu tiên)

1. Tạo unit `rewarded_skin`, `rewarded_prayer_x2` và điền vào `AdUnitIds.rewarded` (lỗi #1, đang mất doanh thu rewarded).
2. Tách unit trùng/sai format: `native_quran_detail`, `native_pray`, `banner_calendar`; cho ToolPage dùng unit riêng theo công cụ (lỗi #3–#5).
3. Viết `AdGate` (một chỗ duy nhất quyết định "có được hiện ad full màn không"): gom R1–R4, R7–R9, đếm theo ngày trong Hive (`ads_box`: `fs_count_<yyyyMMdd>`, `last_fullscreen_at`, `install_at`, `last_open_at`, `launched_from_notification`).
4. `AppAds`: thêm cooldown + cap/ngày, bỏ qua khi mở từ notification (lỗi #6).
5. Gắn trigger interstitial khi thoát ToolPage/feature, chỉ load interstitial khi `ads_inter_inapp` bật và đã vào P2 (lỗi #2).
6. Thêm key mục 4.2 vào `setDefaults` với giá trị an toàn; chuyển các số đang cứng (30s, openCount 4, splash timeout) sang Remote Config.
7. Log Analytics: `ad_impression_<placement>`, `ad_blocked_<rule>` (để biết rule nào chặn nhiều), kết hợp funnel onboarding đã có.

## Show rate (2026-12-06)

Show rate = impressions / matched requests: every ad that loads and is never shown lowers it. Rules in the code:

- At launch only the splash banner and the Home native (or the language natives on first run) are preloaded. Nothing is preloaded for screens not opened yet; Home's banner loads once the Home native is closed. Expired preloads are dropped, not reloaded. Loaded natives are kept when the skin changes.
- In-app interstitial: loaded when a tool/feature page opens, ~15 s before a surah read counts (`inter_surah_min_read_seconds`), or when one dhikr is left in an azkar category — and only if the next such event may show one (every-N) and AdPolicy caps are not used up (`AdPolicy.mayShowThisSession`). Not reloaded after a show.
- After-prayer interstitial: loaded as the prayer is marked, only if this mark is the every-N one and caps allow; shown when the popup closes.
- App open: loaded when the app goes to the background, only if AdPolicy may still show one this session. Not loaded at launch.
- Rewarded: skin/bead ad loads when the unlock sheet opens (the button waits for it); x2 hasanat loads when the prayer popup opens and the button appears once ready. Nothing loaded "for next time".
