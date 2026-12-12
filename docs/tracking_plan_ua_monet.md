# Tracking plan cho UA & Monetization — Quran Pro 1.1.8

Ngày rà soát: 2026-12-10. Phạm vi gồm toàn bộ `lib/` và cấu hình Firebase/AdMob trong code. Chưa sửa dòng code nào.

---

## 1. Kết luận nhanh

App đã có nền tracking khá hơn mức trung bình của app indie:

- 18 screen view.
- Khoảng 126 button tap.
- Funnel onboarding.
- Doanh thu quảng cáo theo từng impression (`ad_revenue`), có placement.
- Sự kiện kiếm và tiêu Điểm.

Tuy vậy, nếu mục tiêu là **chạy UA có lãi**, tức Google App Campaigns tối ưu theo tCPA/tROAS và sau này là Meta/TikTok, thì còn **5 lỗ hổng lớn**:

| # | Lỗ hổng | Hệ quả |
|---|---|---|
| 1 | **Không có CMP/UMP consent (GDPR) và Consent Mode v2** | Ở EEA/UK, AdMob chỉ phục vụ quảng cáo hạn chế nên eCPM giảm mạnh. Google Ads không dùng được audience và conversion của user EEA. Đây là thị trường có nhiều Muslim trả eCPM cao (FR, DE, UK, NL, BE). |
| 2 | **Hành động cốt lõi không phải là event riêng** | `prayer_marked` chỉ là giá trị của param `button` bên trong `button_tap`. Vì vậy không chọn được nó làm key event hay conversion để import vào Google Ads. |
| 3 | **Không có tín hiệu "user tốt" sớm cho thuật toán UA** | Cần các event bắn trong 24–72h đầu và dự báo được retention/LTV: quyền thông báo, lần đầu đánh dấu cầu nguyện, quay lại D1, các mốc doanh thu quảng cáo tích luỹ. |
| 4 | **Không đo được funnel quảng cáo theo placement** | Hiện chỉ biết lúc đã có tiền. Không biết bao nhiêu cơ hội bị chặn bởi cap/cooldown/giờ cầu nguyện, tỉ lệ no-fill hay tỉ lệ show fail. Vì thế không tối ưu Remote Config bằng dữ liệu được. |
| 5 | **Gần như không có user property** | Chỉ có `onboarding_step`. Không cắt được cohort theo premium, quyền thông báo, phương pháp tính giờ hay ngôn ngữ để làm audience, A/B test hoặc nhắm Remote Config. |

Ngoài ra có 3 lỗi vệ sinh dữ liệu cần sửa trước khi tin vào số liệu (mục 4).

---

## 2. Hiện trạng (những gì đã có)

| Nhóm | Event / cơ chế | Nơi bắn |
|---|---|---|
| Lớp bọc chung | `AnalyticsService.trackScreenView / trackButtonTap / trackEvent`. Có đếm local và tự chuẩn hoá tên ≤ 40 ký tự. | `lib/core/services/analytics_service.dart` |
| Funnel cài đặt | `funnel_splash_view` → … → `funnel_main_reach`, có `elapsed_s` và user property `onboarding_step` | `lib/core/services/onboarding_funnel.dart` |
| Doanh thu quảng cáo | `ad_revenue` (value, currency, ad_source, ad_format, placement, precision). Có công tắc `log_ad_impression_manual`. | `lib/core/ads/ad_revenue_logger.dart`, được gọi từ banner, native, interstitial, rewarded, app open |
| IAP | `purchase_result` (product, status), `premium_paywall_open` | `shop_page.dart:101`, `:135` |
| Điểm | `points_earned` (task, points, balance), `points_spent` (item, cost, balance) | `reward_points_service.dart:132`, `:147` |
| Rewarded x2 | `prayer_x2_offered / tapped / rewarded` | prayer tracker |
| Retention hooks | `home_widget_*`, `alarm_display_*`, `notification_permission_request`, `in_app_prayer_alarm_show`, `app_update_prompt_show` | nhiều chỗ |
| Offline | `offline_*` (gate, limit, download, ad unlock) | `lib/core/offline/` |
| Gallery | `gallery_card_view / share / download / premium_*` | `card_detail_page.dart` |

---

## 3. Đề xuất theo mức ưu tiên

### P0 — làm trước khi chi đồng UA nào

#### 3.1 Consent (UMP) và Consent Mode v2

- **Ở đâu:** trong `main.dart`, trước `AdsService.instance.initialize()` (dòng ~92). Thứ tự gọi là: `ConsentInformation.instance.requestConsentInfoUpdate()`, sau đó `ConsentForm.loadAndShowConsentFormIfRequired()`, rồi mới khởi tạo MobileAds. Gói `google_mobile_ads` đã có sẵn UMP, không cần thêm thư viện.
- **Firebase:** gọi `FirebaseAnalytics.instance.setConsent(adStorage, analyticsStorage, adUserData, adPersonalization)` theo kết quả consent.
- **Cài đặt:** thêm mục "Quyền riêng tư" để mở lại form (`ConsentForm.showPrivacyOptionsForm`). Hiện mục này chỉ bắt buộc khi `privacyOptionsRequirementStatus == required`.
- **Tạo message GDPR trong AdMob:** Privacy & messaging → GDPR. Thao tác này làm trên console, không nằm trong code.
- **Event:** `consent_result` với `{status: obtained|not_required|denied, ads_personalized: bool}`, cộng thêm user property `consent_status`.

#### 3.2 Key event cho UA (event riêng, đặt tên rõ, bắn tối đa 1 lần mỗi install nếu là "first_")

Đây là các event sẽ đánh dấu là **Key event** trong Firebase rồi import vào Google Ads làm conversion. Nguyên tắc chọn:

- Xảy ra sớm (≤ 72h).
- Đủ số lượng: lý tưởng ≥ 10 lần/ngày mỗi chiến dịch, để thuật toán học được.
- Tương quan với retention hoặc LTV.

| Event mới | Bắn khi | Đặt ở | Vai trò |
|---|---|---|---|
| `notif_permission_result` | Có kết quả thật sau khi xin quyền (`granted: bool`). Hiện chỉ có lúc *xin*, chưa có *kết quả*, trừ trong onboarding. | `notification_service.dart:290`. Đọc giá trị trả về của `requestNotificationsPermission()`. | App giờ cầu nguyện sống nhờ thông báo. Đây là chỉ báo retention mạnh nhất. |
| `first_prayer_marked` | Lần đầu đánh dấu một lần cầu nguyện | `prayer_check_button.dart:62` (đặt cạnh `trackButtonTap`) | Kích hoạt core loop. **Ứng viên tCPA số 1.** |
| `prayer_marked` | Mỗi lần đánh dấu (`prayer`, `streak`, `day_offset`) | như trên | Đo mức độ gắn bó. Đưa vào event riêng để làm audience. |
| `first_quran_read` | Mở surah và đọc ≥ 30s lần đầu | `surah_detail_page.dart`. Đã có bộ đếm `inter_surah_min_read_seconds`, dùng lại được. | Kích hoạt nhánh Quran |
| `quran_session_end` | Thoát surah (`surah`, `seconds`, `ayahs_seen`, `audio: bool`) | như trên | Thời lượng đọc, dùng cho LTV model |
| `d1_return` / `d3_active` / `d7_active` | Mở app trong ngày lịch thứ 2; có 3 ngày khác nhau hoạt động trong 7 ngày đầu, v.v. Mỗi mốc 1 lần. | `main.dart:91`, chỗ `app_open`. Lưu ngày cài đặt và tập ngày hoạt động vào Hive. | Tín hiệu retention cho Google Ads. Firebase **không** tự có event này. |
| `adrev_tier_1/2/3` | Doanh thu quảng cáo tích luỹ của user vượt các ngưỡng (mặc định $0.01 / $0.05 / $0.20, chỉnh qua Remote Config) | `AdRevenueLogger.log`: cộng dồn `value` vào Hive rồi so ngưỡng | Proxy cho tROAS khi chưa đủ volume. Đây là cách các studio app quảng cáo hay dùng ("top X% AdLTV"). |
| `streak_reached` | Streak cầu nguyện đạt 3 / 7 / 30 ngày | `prayer_done_popup.dart:190` | Audience trung thành, dùng cho remarketing hoặc lookalike |

Giữ nguyên `button_tap` cho phân tích UX. Event mới **bắn thêm**, không thay thế.

#### 3.3 Funnel quảng cáo theo placement

Mục tiêu là tối ưu hàng chục khoá Remote Config đang có (`fullscreen_max_per_day`, `inter_inapp_every_n_actions`, `fullscreen_quiet_minutes_around_prayer`…) bằng dữ liệu thay vì đoán.

| Event | Params | Đặt ở |
|---|---|---|
| `ad_opportunity` | `format`, `placement`, `result` = `shown` \| `not_loaded` \| `capped` \| `cooldown` \| `quiet_prayer` \| `premium` \| `free_hours` \| `rc_off` | Ngay sau mỗi lần gọi `AdPolicy.blockReason(...)` (`ad_policy.dart:145`). Chuỗi lý do đã có sẵn và đang chỉ được `debugPrint` (ví dụ `ads_service.dart:616-618`). |
| `ad_load_fail` | `format`, `placement`, `error_code`, `latency_ms` | Các `onAdFailedToLoad` trong `ads_service.dart:206, 266, 492, 599`, `ad_preloader.dart`, `base_banner_ad.dart`, `base_native_ad.dart` |
| `ad_show_fail` | `format`, `placement`, `error_code` | `ads_service.dart:315, 410, 537, 640` |
| `ad_click` (custom: `ad_tap`) | `format`, `placement` | `onAdClicked`. Firebase chỉ tự log click khi đã link AdMob, mà khi đó lại không có placement của mình. |
| `rewarded_complete` | `placement`, `reward_granted: bool` | `ads_service.dart:541` (`onUserEarnedReward`) cùng với lúc dismiss |

Có các event này thì tính được: **show rate = shown / opportunity**, **fill = loaded / requested**, **ARPDAU theo placement = Σad_revenue / DAU**. Từ đó biết placement nào nên mở thêm, placement nào gây churn.

> Không log `ad_request` cho banner/native refresh, vì volume quá lớn và ít giá trị. Chỉ log fail.

### P1 — làm cùng đợt hoặc ngay sau

#### 3.4 User properties (tối đa 25; đặt khi giá trị thay đổi và mỗi lần mở app)

| Property | Giá trị | Nguồn |
|---|---|---|
| `is_premium` | `none` \| `remove_ads` \| `skins` \| `bundle` | `iap_service.dart` (`_kRemoveAdsKey`, `skinProductIds`) |
| `notif_granted` | `true`/`false` | lúc mở app |
| `exact_alarm` | `true`/`false` | `canScheduleExactAlarms()` |
| `overlay_granted` | `true`/`false` | alarm display permission |
| `calc_method` / `madhab` | tên phương pháp | settings giờ cầu nguyện |
| `app_lang` | mã ngôn ngữ | locale |
| `active_skin` | id theme | skins |
| `points_bucket` | `0`, `1-99`, `100-499`, `500+` | `reward_points_service` |
| `streak_bucket` | `0`, `1-2`, `3-6`, `7-29`, `30+` | `PrayerTrackerStore.currentStreak` |
| `main_use` | `prayer` \| `quran` \| `both` (tính từ bộ đếm screen sẵn có trong `AnalyticsService.counter`) | `analytics_service.dart` |
| `consent_status` | xem 3.1 | |
| `install_version` | phiên bản lúc cài, ghi 1 lần | `package_info_plus` |

Dùng vào việc:

- Audience cho Google Ads remarketing.
- Điều kiện Remote Config, ví dụ giảm interstitial cho `streak_bucket ≥ 7` để giữ user tốt.
- Cắt kết quả A/B test.

#### 3.5 Funnel IAP đầy đủ

| Event | Params | Đặt ở |
|---|---|---|
| `paywall_view` | `source` (home, skins, settings, iap_offer_after_ads…), `product_focus` | Nơi mở `ShopPage`. Hiện `premium_paywall_open` chưa có `source`. |
| `purchase_start` | `product`, `price`, `currency` | Lúc gọi `buyNonConsumable` trong `iap_service.dart` |
| `purchase_result` (sửa) | thêm `value` (`ProductDetails.rawPrice`), `currency` (`currencyCode`), `source` | Chuyển xuống `iap_service.dart:143`, vì hiện chỉ bắn khi `ShopPage` còn mở |

Firebase tự log `in_app_purchase` kèm doanh thu khi đã link Google Play ↔ Firebase. Phần đó dùng cho ROAS. Các event custom ở trên dùng cho tỉ lệ chuyển đổi paywall.

#### 3.6 Nguồn mở app

`app_open` (`main.dart:91`) nên có thêm `source` = `launcher` \| `notification` \| `adhan_overlay` \| `widget`, cộng `days_since_install`. Mục đích là đo xem thông báo và adhan kéo lại bao nhiêu phiên. Với app loại này, phần lớn phiên đến từ thông báo.

### P2 — khi mở rộng sang kênh UA khác

- **MMP (AppsFlyer hoặc Adjust):** chỉ cần khi chạy thêm Meta, TikTok hoặc Unity. Nếu chỉ chạy Google App Campaigns thì Firebase cộng link Google Ads là đủ, không tốn phí MMP.
- **Meta App Events SDK:** cần nếu chạy Meta Ads mà không có MMP. Hiện `gma_mediation_meta` chỉ là adapter mediation, không gửi event cho Meta Ads.
- **BigQuery export (miễn phí ở mức sandbox):** cần để tính LTV D7/D30 theo cohort, quốc gia và nguồn. Sau đó dùng LTV để đặt tROAS và chọn ngưỡng `adrev_tier_*`.

---

## 4. Lỗi vệ sinh dữ liệu (sửa trước khi đọc số)

1. **Bản debug vẫn gửi analytics lên Firebase production.** Hiện chỉ Crashlytics bị tắt ở debug (`main.dart:141`). Mọi lần test trên emulator, kể cả các lần test chuông báo vừa rồi, đều lẫn vào số liệu thật. Cách sửa: `FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(!kDebugMode)`. Khi cần soi dữ liệu thì dùng DebugView (`adb shell setprop debug.firebase.analytics.app com.hastudio.quran.pro`).
2. **`screen_view` gửi param tên `screen`, không phải `screen_name`/`screen_class`** (`analytics_service.dart:34`). Firebase cần `screen_name` để điền báo cáo "Pages and screens" và path exploration. Nhiều khả năng báo cáo đó hiện chỉ thấy `MainActivity`. Cách sửa: thêm `screen_name: screen`, `screen_class: screen` vào params. Nên kiểm lại bằng DebugView.
3. **`prayer_alarm_schedule` bắn cho mỗi báo thức được lập** (`notification_service.dart:424`). Lịch nhiều ngày × 5 giờ × mỗi lần reschedule nên tạo ra hàng chục event mỗi lần mở app, gây nhiễu và tăng chi phí BigQuery. Cách sửa: gộp thành 1 event `prayer_alarms_scheduled {count, vibrate_count, silent_count}` mỗi lần lập lịch.

Lưu ý thêm:

- Firebase chỉ hiện param trong báo cáo khi đã **đăng ký custom definition**: tối đa 50 event-scoped và 25 user-scoped. Cần đăng ký ngay: `placement`, `ad_format`, `result`, `source`, `prayer`, `product`, `task`, `item`.
- Giới hạn 500 tên event khác nhau. Hiện còn dư nhiều, nhưng **không được** tạo tên event động như `ad_${id}`.

---

## 5. Checklist cấu hình trên console (không phải code)

- [ ] Link **AdMob ↔ Firebase**. Firebase sẽ tự có `ad_impression` kèm value. Nhớ để `log_ad_impression_manual` = false để không nhân đôi doanh thu.
- [ ] Link **Google Play ↔ Firebase**, để có `in_app_purchase` và doanh thu IAP.
- [ ] Link **Firebase ↔ Google Ads**, rồi import key event làm conversion.
- [ ] Đánh dấu Key event: `first_prayer_marked`, `notif_permission_result` (lọc `granted=1` bằng "Create event"), `d1_return`, `adrev_tier_1`, `in_app_purchase`.
- [ ] Đăng ký custom definitions (mục 4).
- [ ] Tạo GDPR message trong AdMob (Privacy & messaging).
- [ ] Bật BigQuery export.
- [ ] Tạo audience: "Đánh dấu ≥ 3 lần trong 7 ngày", "Có quyền thông báo nhưng không mở app 3 ngày", "adrev_tier_2+".

---

## 6. Chiến lược UA gợi ý dựa trên các event trên

1. **Giai đoạn 1 (tuần 1–2): Google App Campaign, tối ưu theo cài đặt (tCPI).** Chọn thị trường giá rẻ có nhiều Muslim (ID, PK, BD, EG, NG, TR, MY, DZ, MA). Mục đích là thu dữ liệu, cho đến khi `first_prayer_marked` có ≥ 10 lần/ngày.
2. **Giai đoạn 2: chuyển sang tCPA theo `first_prayer_marked` hoặc `d1_return`.** Đây là user có kích hoạt thật, nên LTV quảng cáo cao hơn nhiều so với cài rồi bỏ.
3. **Giai đoạn 3: tROAS theo `ad_impression` (value) cộng `in_app_purchase`.** Chỉ làm khi đủ volume, thường ≥ 10 conversion có giá trị mỗi ngày. Trong lúc chờ thì dùng `adrev_tier_2` làm tCPA trung gian.
4. **Song song: thị trường eCPM cao** (SA, AE, KW, QA, UK, FR, DE, US). Chạy chiến dịch riêng với ngân sách riêng. **Bắt buộc phải xong consent (3.1) trước** cho UK và EU.

Công thức theo dõi hằng tuần:

- **ROAS D7** = (Σ`ad_revenue` + Σ`in_app_purchase`) của cohort trong 7 ngày ÷ chi phí UA của cohort.
- **ARPDAU theo placement** dựa vào `ad_revenue.placement`.
- **Show rate theo placement** dựa vào `ad_opportunity`.
- **Retention D1/D7** theo `first_open` cohort, cắt theo `notif_granted`.

---

## 7. Thứ tự triển khai đề xuất (ước lượng công)

| Bước | Nội dung | Công |
|---|---|---|
| 1 | Sửa vệ sinh dữ liệu (mục 4: debug off, screen_name, gộp alarm schedule) | 0.5 ngày |
| 2 | UMP consent và Consent Mode v2 | 1 ngày (kèm test với geography debug EEA) |
| 3 | Key events (3.2) và lifecycle tracker (D1/D3/D7, adrev tiers) | 1 ngày |
| 4 | Funnel quảng cáo (3.3) | 0.5–1 ngày |
| 5 | User properties (3.4), IAP funnel (3.5), nguồn mở app (3.6) | 1 ngày |
| 6 | Cấu hình console (mục 5) | 0.5 ngày |

Tất cả đều là thêm lệnh log, **không đổi hành vi app**. Riêng consent (bước 2) sẽ hiện thêm một form với user ở EEA/UK, và đó là yêu cầu bắt buộc của Google.

---

## 8. Trạng thái triển khai P0 (2026-12-10, chưa commit)

Đã code:
- Mục 4 (vệ sinh dữ liệu): analytics tắt ở debug, trừ khi build với `--dart-define=ANALYTICS_DEBUG=true`. `screen_view` có thêm `screen_name`/`screen_class`. Gộp lịch báo thức thành `prayer_alarms_scheduled {count, vibrate_count, next_in_s}`.
- 3.1 Consent: `lib/core/ads/consent_service.dart`, gọi trong `AdsService.initialize`. Có Consent Mode v2 (đọc IAB TCF qua kênh native `tcfConsent`), event `consent_result` và user property `consent_status`. Mục "Privacy choices" trong Cài đặt chỉ hiện khi UMP yêu cầu. Muốn giả lập EEA thì build debug với `--dart-define=CONSENT_DEBUG_EEA=true`.
- 3.2 Key events: `lib/core/services/ua_events.dart`. Danh sách: `first_notif_granted`, `notif_permission_result`, `first_prayer_marked`, `prayer_marked`, `first_quran_read`, `quran_session_end`, `d1_return`, `d3_active`, **`d7_return`** (đổi tên từ d7_active, nghĩa là mở app trong ngày 7–13), `streak_3/7/30`, `adrev_tier_1/2/3` (Remote Config `adrev_tiers`), user property `notif_granted`. Các event dạng "first_" và Dn chỉ bắn cho bản cài mới. User cài trước bản này được đánh dấu `legacy`.
- 3.3 Funnel quảng cáo: `lib/core/ads/ad_events.dart`, gồm `ad_opportunity` (result: shown, not_loaded, after_rewarded, other_ad_up, premium, rc_off, min_opens, free_hours, no_permission, from_notification, comeback, quiet_prayer, daily_cap, cooldown, placement_cap), `ad_load_fail`, `ad_show_fail`, `ad_tap`, `rewarded_close`.

Đã kiểm trên emulator (release 1.1.8, DebugView): `screen_view` có `_sn`/`_sc` đúng tên màn, `prayer_alarms_scheduled count=34`, `prayer_marked`, `ad_opportunity result=free_hours`, `notif_granted=true`.

Chưa kiểm:
- **Form consent.** UMP báo "no form(s) configured for the input app ID". Cần tạo GDPR message trong AdMob → Privacy & messaging trước.
- Đường cài mới (các event first_*, d1_return), vì emulator đang là bản cài cũ (legacy).
- `ad_load_fail`: lần test không có lỗi load nào.
