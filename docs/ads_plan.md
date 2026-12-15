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
| R1 | **Phiên đầu + 24h đầu sau cài: không ad full màn.** Chỉ banner và native nhỏ. *(Từ 2026-12-13 chỉ còn áp dụng cho app open, xem mục cuối.)* | `fullscreen_free_hours_after_install`, `fullscreen_min_open_count` |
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
- Cap: `inter_inapp_max_per_session` (2), `inter_inapp_max_per_day` (6), gap `gap_inter_inter` (45s).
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

Rút gọn ngày 2026-12-12: từ 111 key còn **27 key**. Đây là danh sách duy nhất còn đúng; key nào không có ở đây thì code không đọc nữa, kể cả khi các mục khác trong tài liệu còn nhắc tới.

| Key | Default | Ý nghĩa |
|---|---|---|
| `ads_global_on_off` | true | Công tắc tổng: false thì tắt mọi ad |
| `ads_banner_on_off` | true | **Mới.** Mọi banner |
| `ads_native_on_off` | true | **Mới.** Mọi native |
| `banner_adaptive_on_off` | true | Banner rộng bằng màn hình. Tắt = cỡ cố định 320x50 (dùng để A/B) |
| `ads_inter_inapp` | true | Mọi inter trong app (về Home, natural break, sau cầu nguyện) |
| `inter_splash_on_off` | true | Ad sau splash: lần đầu mở app là native toàn màn, các lần sau là inter |
| `native_after_splash_on_off` | true | Native toàn màn sau splash ở các lần mở app chẵn (từ lần 4). Tắt khi AdMob cảnh báo, không cần ra bản mới |
| `ads_open_app` | true | App Open |
| `ads_rewarded` | true | Mọi rewarded (skin, x2, reciter, bản dịch, gallery) |
| `splash_ad_format` | native | A/B ad sau splash: `native`, `app_open`, `app_open_then_native` |
| `gap_inter_inter` | 45 | Gap (giây) giữa 2 inter |
| `gap_inter_open` | 45 | Gap (giây) giữa inter và App Open, cả hai chiều |
| `app_open_cooldown_seconds` | 180 | Gap (giây) giữa 2 App Open |
| `fullscreen_max_per_day` | 10 | Tổng ad full màn mỗi ngày |
| `app_open_max_per_day` | 4 | App Open mỗi ngày |
| `rewarded_max_per_day` | 10 | Rewarded mỗi ngày |
| `points_ads_per_day` | 0 | Rewarded đổi điểm mỗi ngày; 0 = 3 cho nhiệm vụ, 5 cho vòng quay |
| `fullscreen_require_permissions` | false | Chặn ad full màn khi thiếu quyền |
| `fullscreen_skip_from_notification` | false | Không ad full màn khi mở từ notification |
| `fullscreen_quiet_minutes_around_prayer` | 0 | Vùng yên lặng quanh giờ cầu nguyện (phút) |
| `comeback_grace_days` | 0 | Miễn ad cho phiên quay lại sau N ngày |
| `paywall_home_on_off` | true | Paywall khi mở app |
| `paywall_home_every_n_opens` | 3 | Cứ N lần mở app thì hiện paywall |
| `offline_gate_on_off` | true | Khoá công cụ phụ khi không có mạng |
| `latest_version` | (rỗng) | Bản mới nhất trên Play; rỗng = không nhắc cập nhật |

Các giá trị khác (timeout, every-N, số giờ dùng thử...) nằm cố định ở mục "fixed values" trong `remote_config_service.dart`; muốn đổi phải ra bản app mới.

Không còn công tắc riêng từng màn. Từ 2026-12-14 không còn vị trí nào bị tắt riêng trong code: native và banner ở mọi màn chỉ theo `ads_native_on_off` / `ads_banner_on_off`.

Bản app cũ vẫn đọc key cũ: chỉ xoá key cũ trên console khi không còn ai dùng các bản đó.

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

---
## Bỏ các luật chặn (2026-12-10, quyết định của chủ app)

Mặc định trong code (`remote_config_service.dart`) đã đổi:

| Khoá | Cũ | Mới |
|---|---|---|
| `fullscreen_min_open_count` | 3 | 0 |
| `fullscreen_free_hours_after_install` | 24 | 0 |
| `fullscreen_require_permissions` | true | false |
| `fullscreen_skip_from_notification` | true | false |
| `fullscreen_quiet_minutes_around_prayer` | 10 | 0 |
| `comeback_grace_days` | 3 | 0 |

Những gì vẫn giữ:
- Gap giữa các ad full màn (`fullscreen_global_cooldown_seconds` đã bỏ, 2026-12-11; đổi param 2026-12-12): inter và inter cách nhau `gap_inter_inter` (45s); inter và app open, cả hai chiều, cách nhau `gap_inter_open` (45s); app open và app open cách nhau `app_open_cooldown_seconds` (180s).
- Cap mỗi ngày và mỗi phiên.
- Vùng cấm cứng R5.

Thay đổi trong code:
- Khi quay lại app từ notification, app open giờ theo công tắc `fullscreen_skip_from_notification`. Trước đây luôn bị bỏ qua.
- Chốt cứng mới: đang có màn adhan (`PrayerAlarmScreen.openCount > 0`) thì không ad full màn nào hiện, bất kể Remote Config. `ad_opportunity` ghi `result=adhan_screen`.

**Lưu ý:** giá trị publish trên Firebase console ghi đè mặc định trong code. Phải sửa 6 khoá trên ở console thì máy user mới đổi theo.

---
## App Open lúc mở app (cold start), A/B với native toàn màn (2026-12-10)

Hai khoá Remote Config mới:

| Khoá | Mặc định | Ý nghĩa |
|---|---|---|
| `splash_ad_format` | `native` | `native`: native toàn màn sau splash, giữ như cũ. `app_open`: chỉ App Open. `app_open_then_native`: App Open, nếu không có kịp thì hiện native. |
| `splash_app_open_wait_ms` | 3000 | Thời gian chờ App Open tải xong lúc splash kết thúc |

Điều kiện hiện:
- Giống native splash: đã xong onboarding và mở app từ lần thứ `native_fullscreen_min_open_count` (2) trở đi.
- Phải qua đủ AdPolicy của App Open: cap mỗi ngày, cooldown, khoảng cách với ad toàn màn khác.

Cách hiện: App Open hiện đè lên màn kế tiếp, đóng là vào Home. Mỗi lần mở app chỉ có 1 ad toàn màn: App Open đã hiện thì không hiện native nữa. Event `ad_opportunity` ghi `placement=app_open_splash`.

**Chạy A/B:** Firebase → A/B Testing → Remote Config experiment, nhóm gốc `native`, nhóm thử `app_open_then_native`, 50/50. So các chỉ số:
- doanh thu mỗi user: `ad_revenue` / user (ARPDAU);
- retention D1, D7;
- số lần hiển thị mỗi user.

Lưu ý:
- `inter_splash_min_open_count` / `inter_splash_max_per_day` là khoá cũ, code không còn đọc.
- Paywall `paywall_home_on_off` vẫn hiện sau ad mỗi lần mở app, nên user gặp 2 lần chặn liên tiếp. Nên cân nhắc thưa paywall lại.

Đã thử trên emulator: App Open hiện sau splash, Home bên dưới. Đóng ad thì sang paywall, không bị App Open thứ hai lúc resume.

---
## Show rate và match rate thấp: native_quran_list, native_quran_detail, native_99_names (2026-12-10)

Nguyên nhân tìm được trong code:
1. Mỗi lần một ô native trong danh sách được dựng, `AdPreloader.takeNative` xếp hàng tải thêm một quảng cáo cho "ô kế tiếp" (`_repeating`). Việc này xảy ra cả khi ô đó không lấy được quảng cáo tải sẵn nào và tự gửi request riêng. Kết quả là mỗi ô thành 2 request, phần dư phần lớn không bao giờ được xem, nên show rate thấp. Các request dồn dập vào cùng một unit thì làm match rate thấp.
2. Mở danh sách surah thì tải sẵn luôn native của trang chi tiết (`_leadsTo`). Nhưng native đầu tiên của trang chi tiết chỉ nằm sau ayah thứ 8, còn surah ngắn (loại được đọc nhiều nhất) thì không có native nào.
3. Ô quảng cáo bị cuộn khỏi màn hình thì bị huỷ cùng quảng cáo, cuộn lại thì gửi request mới.
4. Azkar dùng chung unit Quran list/detail nên bị cùng các vấn đề trên.

Đã sửa:
- `_repeating` chỉ còn `offlineDownloads`; `_leadsTo` để rỗng.
- Chỉ xếp hàng tải tiếp khi thực sự lấy được một quảng cáo tải sẵn.
- `BaseNativeAd` giữ ô đã có quảng cáo khi cuộn (keep-alive).

Chưa thử trên emulator vì emulator đang bị session khác dùng.
Theo dõi trên AdMob 3–5 ngày sau khi phát hành:
- số request phải giảm rõ;
- show rate và match rate phải tăng;
- số lần hiển thị không được giảm nhiều.

---
## Show rate toàn tài khoản 48% (2026-12-11)

Các chỗ tải quảng cáo mà phần lớn không bao giờ hiện, đã sửa:
1. **Rewarded "x2 sau cầu nguyện" được tải sẵn ở Home, sau 3 giây, và mỗi lần quay lại app**, miễn còn giờ cầu nguyện chưa đánh dấu. Rewarded hết hạn sau 1 giờ nên bị tải đi tải lại, và hầu như không ai xem. Đã bỏ hẳn. Popup cầu nguyện vẫn tự tải khi mở ra, như thiết kế ban đầu.
2. **Native toàn màn sau splash bị tải sẵn ở mọi lần mở app** khi đủ số lần mở, kể cả khi đã hết cap `native_fullscreen_max_per_day` hoặc bị AdPolicy chặn. Giờ thêm điều kiện `AdPolicy.mayShowThisSession(interSplash)`.
3. **Onboarding tải sẵn 5 native ngay lúc splash.** Giờ chỉ tải 2 native của bước chọn ngôn ngữ. Mỗi bước sau được tải trước đúng một bước (bước giới thiệu tính năng bắt đầu tải khi user chọn ngôn ngữ).
4. **Native "sau mỗi lần nhập" ở bước setup bị tải trước một cái.** Giờ chỉ request khi user thực sự nhập.
5. (Sửa ngày 2026-12-10) **Native trong danh sách Quran, 99 tên, Azkar:** bỏ tải dư, giữ ô quảng cáo khi cuộn.

Những chỗ còn cố ý tải trước, vì không tải trước thì không hiện kịp:
- App open: tải lúc app vào nền.
- Interstitial: tải khi mở công cụ.
- Native Home: tải từ lúc splash.
- Native màn cầu nguyện: tải khi rời sang trang con.

---
## Hiện nhanh mà vẫn giữ show rate cao (2026-12-11)

1. **Nhóm native dùng chung** (`ScreenAds.nativePool`): native tải sẵn cho màn này có thể hiện ở màn khác cùng nhóm.
   - `collapse`: Home, pray, Qibla, Tasbih, Qada, Guide, vòng quay (`giftWheel`).
   - `small_list`: Quran list/detail, Azkar list/reader, Offline downloads.
   - Những placement khác (99 tên, onboarding, language, full screen, follow) vẫn chỉ dùng quảng cáo của chính mình.
   - Báo cáo AdMob tính theo unit đã dùng để tải quảng cáo. Muốn xem theo màn thực tế đã hiện thì xem `ad_revenue.placement` trong Firebase.
2. **Tải lúc chạm** (`AdPreloader.warmPage`): áp dụng cho Azkar từ Home, vì màn này đọc dữ liệu xong mới mở. Các màn khác đã bắt đầu tải ngay ở khung hình đầu tiên khi mở, nên không cần.
3. **Ô quảng cáo trong danh sách tải sớm khoảng nửa màn hình** (`kListAdPrefetchExtent` = 500px, mặc định của Flutter là 250px). Áp dụng cho Quran list, trang surah, 99 tên, Azkar, Azkar reader.
4. **Ngưỡng thói quen** `_habitShare` tăng từ 15% lên 40%. Khi chưa học được thói quen của user thì chỉ tải sẵn native màn cầu nguyện.

---
## Tỉ lệ gỡ app: kiểm tra từng nghi vấn (2026-12-11)

1. **Tiếng Việt cứng trên màn adhan: XÁC NHẬN, đã sửa.**
   - Dart không bao giờ gửi `quote` sang native. Native tự điền câu tiếng Việt "Hãy tạm dừng công việc và dành thời gian cho Allah.", và màn adhan toàn màn hình hiện câu đó cho mọi user. Lỗi này vẫn còn cả sau bản sửa 2026-12-10.
   - Bản sửa:
     - Dart gửi `quote` và `body` theo ngôn ngữ app (`prayerAlarmDefaultQuote`).
     - Màn adhan thay câu tiếng Việt cũ trong các báo thức đã lưu (`PrayerAlarmModel.legacyQuote`).
     - Bỏ hết fallback tiếng Việt ở Kotlin và Dart (tên giờ cầu nguyện "Bình minh/Giữa trưa…", "Đã đến giờ…").
   - Bản đã phát hành còn lỗi nặng hơn: tiêu đề thông báo và các nút "Tắt" / "Nhắc lại 10 phút" cũng là tiếng Việt. Đã sửa ngày 2026-12-10.
2. **Báo thức không chính xác: XÁC NHẬN một phần.**
   - Quyền báo thức chính xác chỉ được hỏi ở onboarding (mở trang cài đặt hệ thống) và trong Cài đặt. User bấm back ở trang đó sẽ không bao giờ được nhắc lại.
   - Khi không có quyền, app dùng `setAndAllowWhileIdle` (báo thức không chính xác), có thể kêu trễ.
   - Đã thêm user property `exact_alarm` để so sánh retention giữa hai nhóm có và không có quyền.
3. **Paywall ở mọi lần mở app: XÁC NHẬN, đã giới hạn.** Thêm 2 key Remote Config:
   - `paywall_home_every_n_opens` = 3
   - `paywall_home_max_per_day` = 1
4. **Onboarding dày quảng cáo:** cả 4 bước đều có native, bước setup đổi native sau mỗi lần nhập. Chưa sửa, cần chủ app quyết định.
5. **Native toàn màn sau splash:** từ lần mở thứ 2, tối đa 2 lần/ngày. Chưa sửa.
6. **Dung lượng: KHÔNG phải vấn đề lớn.** APK universal 101 MB chứa 3 bộ thư viện cho 3 kiến trúc CPU. Bản tải từ Play (AAB) chỉ khoảng 40 MB mỗi máy.
7. **Crash:** đã sửa 3 lỗi ngày 2026-12-10.

### Test trên emulator Pixel_7_API37 (2026-12-11)
- App đặt tiếng Indonesia, kích hoạt adhan Subuh, Isya, Magrib bằng cách chỉnh đồng hồ. Màn adhan, câu trích dẫn, tiêu đề thông báo và các nút đều hiện tiếng Indonesia.
- Phát hiện và đã sửa thêm 3 lỗi:
  1. **Bản dịch chỉ được nạp khi user bật "nhắc trước giờ cầu nguyện"** (mặc định tắt), nên hầu hết user không nhận được chữ đã dịch. Giờ luôn nạp `appLocalizations()`.
  2. **Crash `ForegroundServiceDidNotStartInTimeException` với Fajr ngày 0**: id báo thức là 0, mà `startForeground(0)` bị Android từ chối. Thông báo giờ dùng id `70000 + alarmId` (`PrayerAlarmReceiver.notificationId`).
  3. **Khi màn Flutter khởi động âm thanh hoặc bấm nhắc lại / chỉ rung, nó gửi dữ liệu báo thức thiếu nhãn**, nên thông báo bị dựng lại bằng tiếng Anh. Đã thêm `PrayerAlarmData.withTextsFrom` để gộp nhãn từ intent của activity, từ alarm service đang phát, và từ báo thức đã lưu.
- Đã xác nhận: không còn crash; thông báo vẫn giữ tiếng Indonesia sau khi Dart khởi động âm thanh; báo thức nhắc lại giữ đủ nhãn; luồng "chỉ rung" chuyển Subuh sang rung trên Home.

## Inter khi về Home, inter sau splash, gap trên Remote Config, native Home sau inter (2026-12-11)

### Luật
1. **Inter khi rời màn tool về Home** (Qibla, Tasbih, Quran, 99 Names, Calendar, Zakat... mọi màn mở từ Home, `AdsService.onToolExit`). Công tắc: `ads_inter_inapp` (master) + `inter_tool_exit_on_off`. Vẫn giữ `inter_inapp_every_n_actions`, cap `inter_inapp_*`, R5 (không hiện khi màn adhan mở), R6 (Quran dừng audio trước). Tool có "natural break" (Tasbih đạt mục tiêu, lưu thẻ gallery...) thì break đó quyết định thay cho đếm every-N, như trước.
2. **Ad sau splash** (`FullscreenAd.interAfterSplash`). Từ 2026-12-13: **lần mở đầu tiên** là native toàn màn (`ScreenAds.firstOpen`, unit `…/7402389312`; unit này không trả ad thì thử `…/9729344762`), hiện trước onboarding, splash chờ tối đa 3 giây, tới trễ thì bỏ, nút đóng hiện sau 2 giây. Onboarding chỉ mở sau khi đóng ad, để native ngôn ngữ không bị tính hiển thị khi còn bị che. Log `ad_opportunity` với `placement = native_first_open`. **Các lần sau** là inter như cũ (`AdsService.showSplashInter`). Không hiện nếu app open lúc launch đã hiện, và không load khi `splash_ad_format = app_open`. Load từ lúc launch (`AdPreloader.preloadStartupAds`), splash chờ thêm tối đa `inter_splash_wait_ms`. Không hiện được thì ad đã load chuyển sang làm inter cho lần thoát tool kế tiếp (không bỏ phí, giữ show rate). Đã hiện thì không hiện native toàn màn.
3. **Gap giữa các ad full màn** (`AdGaps`, kiểm trong `AdPolicy.blockReason`). Không còn cooldown chung `fullscreen_global_cooldown_seconds`:
   - inter → inter: `gap_inter_inter`; app open → inter: `gap_inter_open` (áp cho inter thoát tool, sau prayer, natural break; inter sau splash được miễn);
   - inter → app open: `gap_inter_open`; app open → app open: `app_open_cooldown_seconds`.
   Đặt 0 để tắt. Lý do bị chặn log `ad_opportunity` với `result = gap`.
4. **Native Home phụ thuộc inter** (`HomeNativeInterGate` trong `HomeNativeOverlay.interGate`):
   - Về Home mà CÓ inter (thoát tool, hoặc inter sau splash): không load native, chỉ banner. User đứng yên ở Home đủ `home_native_after_inter_seconds` thì native load lại (banner nhường chỗ khi native load xong). App đang ở nền khi hết giờ thì native load khi user quay lại (sau app open nếu có).
   - Rời Home trong lúc chờ: huỷ đếm. Về Home KHÔNG có inter: native như bình thường.
   - User tự đóng native: từ 2026-12-14 native không tự hiện lại khi user còn ở màn đó, xem cuối tài liệu.

### Remote Config mới (mặc định trong `remote_config_service.dart`)
| Key | Mặc định | Ý nghĩa |
|---|---|---|
| `gap_inter_inter` | 45 | Gap tối thiểu (giây) giữa 2 inter bất kỳ |
| `gap_inter_open` | 45 | Gap tối thiểu (giây) giữa inter và app open, cả hai chiều |
| `inter_tool_exit_on_off` | true | Inter khi từ tool về Home (cần thêm `ads_inter_inapp`) |
| `inter_splash_on_off` | false | Inter sau splash (debug luôn bật như các công tắc format khác). **Bật trên console khi muốn chạy** |
| `inter_splash_max_per_day` | 2 | Cap/ngày của inter sau splash (riêng, không tính vào cap in-app) |
| `inter_splash_wait_ms` | 3000 | Splash chờ inter load tối đa bao lâu |
| `inter_splash_unit_id` | '' | Unit riêng khi tạo trên AdMob; rỗng = dùng unit `inter_inapp` |
| `home_native_after_inter_seconds` | 60 | Native Home quay lại sau N s đứng ở Home kể từ inter (0 = hiện ngay) |

### Kiểm tra
- Unit test: `test/core/ads/ad_gaps_test.dart` (gap 3 chiều, tắt bằng 0, native sau inter: chờ đủ 60 s, rời Home huỷ, về không inter thì native ngay).
- Bản debug bỏ qua luật tần suất (cap, lần mở đầu, vùng yên lặng...) nhưng VẪN giữ các gap, để lúc test thấy đúng như Remote Config; build với `--dart-define=ADS_NO_GAPS=true` để tắt cả gap.

## Bỏ luật chặn theo giờ sau cài (2026-12-11, quyết định của chủ app)
- `AdPolicy` không còn đọc `fullscreen_free_hours_after_install` và `fullscreen_min_open_count`. Không còn khoá Hive `ads_install_at`.
- Luật R1 mới, cứng trong code: **chỉ lần mở app đầu tiên sau khi cài** (`app_open_count == 0` lúc `AdPolicy.init`, trước khi splash đếm lần mở) không có ad full màn nào (app open, inter, inter sau splash, prayer done). Từ lần mở thứ 2 trở đi, kể cả cùng ngày cài, ad full màn chạy theo các luật còn lại (quyền, notification, comeback, giờ cầu nguyện, cap, cooldown, gap).
- `ad_opportunity` ghi `result=min_opens` cho lần mở đầu; `free_hours` không còn xuất hiện ở bản mới.
- Lý do: trên máy thật (release 1.1.9, 2026-12-11) Remote Config đang đặt free hours > 0 nên mọi inter bị chặn tới 24h sau cài.
- (cập nhật cùng ngày) **Inter sau splash hiện ở mọi lần mở app lạnh trừ lần đầu.** `FullscreenAd.interAfterSplash` không còn bị comeback, quiet window quanh giờ cầu nguyện, cap/ngày (`inter_splash_max_per_day`, `fullscreen_max_per_day`), cooldown hay gap chặn. Vẫn chặn khi: Premium/remove ads, màn adhan đang mở, `ads_global_on_off` tắt, lần mở đầu tiên, chưa xong onboarding, `fullscreen_require_permissions` (đang bật trên console) khi thiếu quyền, `fullscreen_skip_from_notification`, App Open đã hiện lúc launch (`splash_ad_format`), và ad chưa load kịp trong `inter_splash_wait_ms`.

## Native hiện ngay, mẫu item mới, lời nhắc khi back (2026-12-12)
- **Native cls có sẵn khi mở màn** (từ 2026-12-14 chỉ giữ khi user đã chạm Home hoặc hay mở công cụ, và dùng chung 1 cái với Home, xem cuối tài liệu): `AdPreloader.keepPinnedSpare()` giữ 1 native dùng chung (pool `collapse` trừ Home) ngay khi native của Home xong, và nạp lại sau mỗi lần dùng. Đổi lại mỗi phiên có thể dư 1 native đã tải mà không hiện (show rate giảm nhẹ).
- Request cho lần sau đợi `AdPreloader.afterScreenOpens` (2 s) để không giành luồng chính lúc màn đang mở.
- Khung chờ nằm phía sau quảng cáo tới 8 s, nên không còn thẻ trắng lúc platform view chưa vẽ (trừ mẫu `language`, nền trong suốt).
- **Ad item trong list** (`layout_native_template_small.xml`, cao 144): ảnh 128dp bo góc, hàng icon + "Ad" + nhà quảng cáo, tiêu đề 1 dòng, mô tả, CTA. Ad không có icon thì dùng ảnh của ad.
- **Lời nhắc khi back** (`ExitMessageScope`): hiện ở **mọi** lần back (nút trên thanh tiêu đề và back của máy), có quảng cáo hay không; có interstitial thì phải bấm Tiếp tục rồi quảng cáo mới hiện (chủ app chốt 2026-12-13). Nút back trên thanh tiêu đề dùng chung `AppBackButton` (`maybePop`), không gọi thẳng `Navigator.pop`. Áp dụng cho các màn mở ở Home (Quran, Qibla, Tasbih, 99 Names, Lịch, Gallery, Azkar, Khatm, Zakat, Hướng dẫn, Qada, Ramadan, Nhịn chay, Theo dõi cầu nguyện). Không áp dụng: user Premium, "Xem thêm", màn mở từ adhan. Sự kiện: `exit_message_show` và nút `exit_message` / `continue`, `premium`.

| Key | Mặc định | Ý nghĩa |
|---|---|---|
| `exit_message_on_off` | true | Lời nhắc khi back, có nút Tiếp tục và Premium |

## Inter chỉ chặn theo gap (2026-12-13)

Quyết định của chủ app: đủ gap là hiện.
- Áp cho inter khi về Home, "More", natural break, sau cầu nguyện: chỉ xét `gap_inter_inter` và `gap_inter_open`. Bỏ: lần mở đầu tiên, `fullscreen_require_permissions`, `fullscreen_skip_from_notification`, `comeback_grace_days`, vùng yên lặng quanh giờ cầu nguyện, mọi cap/ngày và cap/phiên.
- Inter sau splash: hiện ở mọi lần mở lạnh từ lần 2, không gap, không cap (lần đầu là native toàn màn).
- App không còn đọc `inter_inapp_max_per_day`, `inter_inapp_max_per_session`, `inter_splash_max_per_day`.
- Vẫn giữ: Premium, `ads_global_on_off`, công tắc format, không đè màn adhan, không hiện trong 60 giây sau rewarded.
- Tần suất *gọi* giữ nguyên: mỗi 3 lần đánh dấu cầu nguyện, mỗi 2 lần rời surah (đọc từ 2 phút).
- App open vẫn theo các luật cũ (quyền, cap, lần mở đầu...).

## Inter khi nhấn công cụ (2026-12-13)

- Nhấn một công cụ (lưới trên Home hoặc trang "Xem thêm"): inter in-app hiện trước, đóng xong thì mở công cụ (`AdsService.beforeTool`, `ad_opportunity` placement `inter_tool_open`; nút "Xem thêm" vẫn là `inter_tool_more`).
- Chỉ xét `gap_inter_inter` và `gap_inter_open`, như mọi inter in-app. Chưa đủ gap hoặc inter chưa tải xong: mở công cụ ngay, không chờ.
- Không áp dụng khi công cụ mở từ thông báo, màn adhan, gợi ý trong ngày hay màn Giao diện.

## Preload và fill, native sau splash, banner tự đổi (2026-12-14)

### Preload có làm giảm fill không
- AdMob: match rate (fill) = số request có ad / tổng request; show rate = số lần hiện / số request có ad. Ad tải sẵn mà không hiện kéo **show rate** xuống. Request thừa và xin lại sau khi hết ad kéo **match rate** xuống. Google không có tài liệu nào nói riêng việc preload làm giảm fill.
- Nguồn: [giảm doanh thu](https://support.google.com/admob/checklist/10424733) (match rate thấp có thể do số request tăng), [native](https://developers.google.com/admob/android/native) (không nên load lại ngay trong `onAdFailedToLoad`, chỉ tải sẵn vừa đủ dùng), [match rate](https://support.google.com/admob/answer/9654749).
- Đã sửa:
  - Nhóm native `collapse` chỉ có **1 cái dự trữ chung** cho Home và các màn (trước có thể tới 3).
  - Dự trữ và inter trong app chỉ tải khi user **đã chạm vào Home**, hoặc hay mở công cụ (từ 5 lần mở app, số lượt vào công cụ ≥ số lần mở app).
  - Không xin lại sau lỗi 1, 3, 9 (`adRetryIsPointless`). Lỗi 0 và 2 vẫn thử lại 1 lần.
  - Lần chạy đầu: native Home tải ở bước cuối của onboarding.
- Số request được kiểm bằng `test/core/ads/ad_request_count_test.dart`.

### Native toàn màn sau splash (quyết định của chủ app)
- Lần mở 1: native toàn màn trước onboarding, như cũ. Lần 2 và các lần lẻ: chỉ inter.
- Lần chẵn từ lần 4 (`AdPolicy.nativeFollowsSplash`): inter, đóng inter thì tới 1 native toàn màn. Không có inter thì chỉ native. Native chưa tải xong khi inter đóng thì vào Home luôn. Nút đóng hiện sau 2 giây, nút back của máy đóng ad chứ không thoát app.
- Native chỉ được dựng sau khi inter đã đóng, Home chỉ được dựng sau khi native đóng, nên không có lượt hiển thị bị che.
- **Rủi ro:** Google ghi "ngay sau một interstitial khác" là ví dụ [không được phép](https://support.google.com/admob/answer/6201362). Native toàn màn không phải định dạng interstitial, nhưng trải nghiệm giống hệt. Theo dõi Policy center; tắt bằng `native_after_splash_on_off`.
- Log `ad_opportunity` với `placement = native_after_splash`.

### Đóng native rồi tới banner
- Chọn: **đóng hẳn native, rồi hiện banner**. Không thu nhỏ chính ad đó: không có thêm lượt hiển thị, và user đã bấm đóng mà ad vẫn còn.
- Banner đổi mỗi **60 giây** (`BaseBannerAd.refreshInterval`) kèm hiệu ứng trượt. [Google khuyên](https://support.google.com/admob/answer/2936217) giữ ad từ 60 giây trở lên, đổi nhanh hơn có thể làm giảm fill; [mức tùy chỉnh trên AdMob](https://support.google.com/admob/answer/3245199) là 30–150 giây.
- Chỉ xin banner mới khi đang nhìn thấy: không xin khi có màn khác đè lên, có ad toàn màn hoặc app ở nền. Không có ad mới thì giữ cái cũ. Nếu AdMob tự làm mới trước thì đếm lại từ đầu, nên hai bên không cộng dồn.
- Quay lại màn trong vòng 60 giây thì giữ banner cũ, không xin lại.
- Native **không tự bật lại** sau 50 giây khi user còn ở màn đó. Nó trở lại ở lần vào màn sau, sớm nhất 50 giây sau khi đóng.
- Áp dụng cho Home và các màn dùng `PrayerScreenAds`.
- **Đã sửa lỗi:** khi AdMob tự làm mới, `onAdLoaded` / `onAdFailedToLoad` chạy lại trên chính banner đang hiện và app huỷ nó. Ảnh hưởng mọi banner nếu ad unit bật tự làm mới. Test: `test/core/ads/banner_refresh_test.dart`.

## Tăng doanh thu (2026-12-14)

- **Banner rộng bằng màn hình** (anchored adaptive, khoảng 60dp) thay cho 320x50, ở mọi vị trí banner. Google thiết kế cỡ này để [thay cho 320x50](https://developers.google.com/admob/cpp/banner/anchored-adaptive). Không dùng bản "large" (123dp) vì quá cao. Công tắc: `banner_adaptive_on_off`.
- **Mặc định bật** `ads_inter_inapp` và `ads_open_app`. Giá trị đã publish trên console vẫn thắng mặc định này.
- **Mở các vị trí bị tắt trong code ở bản release:** native ở màn theo dõi cầu nguyện và Prayer guide, banner ở Qada và Prayer guide.
- **Thêm banner:** Gallery (trước không có ad nào), 99 Names sau khi đóng native.
- **Banner đổi mỗi 60 giây** cũng áp dụng cho Lịch, Thông điệp, và các màn dùng banner chung (Khatm, Zakat, Ramadan, Nhịn chay, Gallery). Không áp dụng cho splash và màn adhan.
- **Inter sau splash có unit riêng** `…/6251246714` (`inter_splash`), không còn dùng chung `inter_inapp`. Nếu splash không hiện được, ad đã tải vẫn chuyển sang inter trong app; AdMob tính lượt đó cho `inter_splash`.
- **Banner trang đọc surah có unit riêng** `…/3625083377` (`banner_surah`), không còn dùng chung `banner_tool`.
- **Banner màn adhan có unit riêng** `…/8211049856` (`banner_alarm`), để tắt riêng được trên AdMob.
- **Nên A/B:** `banner_adaptive_on_off` (true / false) và `ads_open_app` (true / false). So `ad_revenue` trên mỗi user và retention D1, D7.
- **Chưa xử lý:** màn adhan có banner và hiện được trên màn hình khoá. [Google Play cấm](https://support.google.com/googleplay/android-developer/answer/9857753) đặt ads trên màn hình khoá nếu app không phải app màn hình khoá.
