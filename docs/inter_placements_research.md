# Interstitial: còn đặt được ở đâu? (2026-12-10)

Phạm vi rà soát gồm toàn bộ trigger interstitial trong code (`AdsService`, `AdPolicy`) và mọi trang tính năng của app, đối chiếu với quy tắc chống churn R1–R12 trong `docs/ads_plan.md`.

---

## 1. Hiện trạng: inter đang có ở đâu

| Loại | Trigger | Điều kiện chính | Mặc định trong code |
|---|---|---|---|
| **Thoát tool về Home** (`onToolExit`) | Mọi trang mở từ Home: Qibla, Quran, Tasbih, 99 Names, Lịch, Gallery, Azkar, Khatm, Zakat, Guide, Qada, Ramadan, Fasting, Skin | Cứ mỗi 3 lần thoát xét 1 lần (`inter_inapp_every_n_actions`) | bật |
| **Điểm dừng tự nhiên** (`InterBreak`) | `surahExit` (đọc ≥ 90s, mỗi 2 lần), `azkarDone`, `tasbihGoal`, `gallerySave`, `khatmDone` | Bỏ qua bộ đếm N: lần thoát kế tiếp được xét ngay | bật |
| **Sau khi đánh dấu cầu nguyện** (`inter_prayer_done`) | Đóng popup "đã cầu nguyện" | Cứ mỗi 3 lần, tối đa 1/ngày, bỏ qua nếu vừa xem rewarded | **tắt** (`inter_prayer_done_on_off: false`) |
| **Native fullscreen sau splash** | Splash | Từ lần mở thứ 2, tối đa 2/ngày | **tắt** (`native_fullscreen_on_off: false`) |
| **App open** | Quay lại app sau ≥ 30s | Cooldown 180s, tối đa 4/ngày | bật |

Cap chung: inter in-app tối đa **2/phiên, 6/ngày**, cách nhau 90s. Tổng ad full màn tối đa 8/ngày, cách nhau 60s.

Phiên bị chặn hoàn toàn trong các trường hợp sau:
- 24h đầu sau cài, hoặc chưa đủ 3 lần mở app.
- Thiếu quyền thông báo hoặc exact alarm.
- **Mở app từ notification/adhan.**
- User quay lại sau ≥ 3 ngày không mở.
- ±10 phút quanh giờ cầu nguyện.

### Kết luận quan trọng trước khi thêm chỗ mới

1. **Mọi lối thoát về Home đều đã là cơ hội inter.** Không còn trang tính năng nào "trống" theo nghĩa thoát ra. Thêm chỗ mới chỉ có ý nghĩa ở **điểm dừng tự nhiên**, tức khoảnh khắc user vừa *hoàn thành* một việc. Ở đó inter được ưu tiên hơn đếm N, nên show rate cao hơn mà khó chịu ít hơn.
2. **Đòn bẩy doanh thu lớn nhất có thể không phải vị trí mà là cap và cổng chặn.**
   - App giờ cầu nguyện có rất nhiều phiên mở từ adhan/notification (R3 chặn cả phiên). Các phiên còn lại thường ngắn, nên cap 2/phiên ít khi chạm tới.
   - Hai vị trí mạnh nhất đang **tắt trong code**: `inter_prayer_done` và native fullscreen. Cần xem giá trị thật trên Firebase Remote Config production. Nếu đang tắt, bật thử bằng A/B test sẽ có tác dụng hơn thêm 5 vị trí mới.
3. **Đo trước khi thêm.** Event `ad_opportunity` (vừa thêm ở bản P0 analytics) trả lời đúng câu hỏi này:
   - Nhiều `placement_cap` / `daily_cap` → thêm vị trí vô ích, phải nới cap.
   - Nhiều `not_loaded` → lỗi preload, sửa preload trước.
   - Ít cơ hội và phần lớn là `shown` → mới cần thêm điểm dừng.
   - Nên chạy 1–2 tuần sau khi ra bản có P0.

---

## 2. Vị trí mới đề xuất (xếp theo độ ưu tiên)

Tất cả đều dùng cơ chế sẵn có `noteBreak(InterBreak.x)`:
- Không show ngay lúc hoàn thành. Chỉ show khi user **thoát** trang, nhờ đó không cắt ngang việc user đang làm.
- Vẫn qua đủ R1–R12 và cap chung.
- Mỗi vị trí có công tắc Remote Config riêng `inter_<tên>_on_off`.

| # | Vị trí | Trigger (noteBreak khi…) | Hook trong code | Tần suất | Rủi ro churn | Mặc định đề xuất |
|---|---|---|---|---|---|---|
| 1 | **Fasting: ghi một ngày nhịn chay / bù Ramadan** (`fastingLogged`) | Bấm log fast / log Ramadan / chọn loại fast | `lib/features/fasting/presentation/fasting_page.dart:58`, `:62` | ~1/ngày, **tăng vọt trong Ramadan**. Ramadan 2027 bắt đầu khoảng 8/2, cũng là mùa eCPM cao nhất của app Muslim. | Thấp. Việc ghi xong là xong. Iftar/suhoor đã nằm trong vùng yên lặng quanh Maghrib/Fajr (R4). | **bật** |
| 2 | **Zakat: thoát sau khi đã nhập tài sản** (`zakatDone`) | Thoát trang khi có ít nhất 1 ô tài sản > 0 (kết quả tính trực tiếp, không có nút "Tính") | `lib/features/zakat/zakat_page.dart` (`_result`, khi `dispose`/pop) | Rất thấp (vài lần/năm, nhiều nhất trong Ramadan) | Rất thấp. User đã có câu trả lời. | **bật** |
| 3 | **Gallery: xem N thẻ** (`galleryBrowse`) | Cứ mỗi N thẻ xem trong phiên (mặc định 8), show khi thoát Gallery về Home | `lib/features/gallery/presentation/pages/card_detail_page.dart:199` (`_trackView`) | Trung bình. Đây là nội dung giải trí (thẻ trích dẫn), giống app hình nền, là chỗ quen thuộc của "inter mỗi N item". | Thấp–trung bình | bật, N=8 (`inter_gallery_browse_every_n`) |
| 4 | **Tải xong audio Quran** (`downloadDone`) | Một lượt tải reciter/surah hoàn tất, show khi thoát Quran về Home | `lib/features/quran/presentation/pages/quran_downloads_page.dart` (callback tải xong) | Thấp | Thấp. User vừa chờ tải và đã xong việc. | bật |
| 5 | **Qada: đánh dấu đã bù một lần cầu nguyện** (`qadaLogged`) | Bấm đánh dấu bù (không tính nút "Ước tính") | `lib/features/qada/presentation/qada_page.dart:190` | Thấp–trung bình | **Trung bình.** Đây là hành vi cầu nguyện, cùng loại với prayer tracker (ads_plan ghi ⛔ cho prayer tracker, chỉ `inter_prayer_done` được phép, mỗi 3 lần, 1/ngày). | **tắt**, chỉ bật bằng A/B test |
| 6 | **Hifz: xong một vòng học thuộc** (`hifzDone`) | Đóng phiên hifz đã chạy đủ ít nhất 1 vòng | `lib/features/quran/presentation/pages/surah_detail_page.dart:91` (`_openHifz`) | Thấp | Trung bình. Đây là Quran, chỉ nên đi kèm luật `surahExit` (audio đã dừng, R6). | tắt, A/B test |

Cần thêm 4 giá trị mới vào enum `InterBreak`: `fastingLogged`, `zakatDone`, `galleryBrowse`, `downloadDone`. Hai giá trị `qadaLogged` và `hifzDone` cũng thêm luôn nhưng để công tắc tắt. Mỗi giá trị cần một nhánh trong `AdsService._breakOn` và một khoá Remote Config. `ad_opportunity` sẽ tự ghi các placement `inter_fasting_logged`, `inter_zakat_done`… theo tên enum.

### Vị trí đã cân nhắc nhưng **không nên** đặt

| Vị trí | Lý do không đặt |
|---|---|
| Qibla: lúc la bàn chỉ đúng Kaaba | User tìm Qibla để **cầu nguyện ngay sau đó**. Ad lúc này là lý do gỡ app hàng đầu. Lối thoát Qibla đã được tính vào bộ đếm. |
| Prayer guide (Wudu & Salah): lúc đọc xong bước cuối | User học wudu/salah thường để đi cầu nguyện luôn. Không có "khoảnh khắc xong" rõ ràng (trang cuộn). Giữ lối thoát như cũ. |
| Giữa lúc đọc Quran (mỗi N trang/juz) | Vi phạm sự tôn nghiêm và R6. Rủi ro review 1 sao rất cao. Đã có `surahExit` sau khi đọc ≥ 90s. |
| Sau khi áp dụng theme (Skin) | User vừa đổi theme và muốn xem ngay. Ad che mất thứ họ vừa chọn. Lối thoát Skin đã có. |
| Đóng Cài đặt / sau khi chỉnh báo thức, chọn vị trí | Thuộc luồng cài báo thức (R2/R5). Cài sai thì báo thức không kêu, user gỡ app. |
| Lúc nhận Điểm / hoàn thành nhiệm vụ Điểm | Dễ bị coi là "thưởng bằng ad", lẫn với rewarded. Làm giảm giá trị của Điểm. |
| Mở trang (thay vì thoát) | Trái với nguyên tắc đã chọn: inter chỉ khi thoát, không chặn user đang muốn vào việc. |
| Shop, màn adhan, prompt quyền, widget | Vùng cấm tuyệt đối (ads_plan 2.6, policy AdMob). |

---

## 3. Thử nghiệm đề xuất (Firebase A/B Testing qua Remote Config)

| Thử nghiệm | Nhóm A | Nhóm B | Chỉ số chính | Chỉ số chặn (guardrail) |
|---|---|---|---|---|
| Bật inter sau cầu nguyện | `inter_prayer_done_on_off=false` | `true` (mỗi 3 lần, 1/ngày) | ARPDAU (`ad_revenue`) | Retention D7, `prayer_marked`/user, tỉ lệ gỡ app |
| Bật native fullscreen sau splash | off | on | ARPDAU | D1/D7, thời gian phiên |
| Điểm dừng mới (#1–#4) | công tắc off | on | ARPDAU, `ad_opportunity(result=shown)` | D7, `fasting_log`/user |
| Nới cap phiên | `inter_inapp_max_per_session=2` | `3` | ARPDAU | D7 |

Luật dừng: nếu retention D7 của nhóm B giảm quá 1 điểm % so với A thì dừng, dù doanh thu tăng. Lý do: LTV của app giờ cầu nguyện đến từ việc user giữ app nhiều tháng.

---

## 4. Thứ tự làm đề xuất

1. Ra bản có P0 analytics. Đồng thời kiểm tra Remote Config production: `inter_prayer_done_on_off`, `native_fullscreen_on_off`, `inter_inapp_*`.
2. Code 4 điểm dừng #1–#4 (khoảng nửa ngày) và đưa vào cùng bản trước Ramadan, ra giữa tháng 1/2027.
3. Sau 1–2 tuần có dữ liệu `ad_opportunity`, quyết định nới cap hoặc bật #5/#6 bằng A/B test.

---

## 5. Trạng thái (2026-12-10, chưa commit)

Đã code 4 điểm dừng #1–#4:
- Enum `InterBreak` có thêm `fastingLogged`, `zakatDone`, `galleryBrowse`, `downloadDone`.
- Khoá Remote Config mới: `inter_fasting_logged_on_off`, `inter_zakat_done_on_off`, `inter_gallery_browse_on_off`, `inter_gallery_browse_every_n` (8), `inter_download_done_on_off`. Tất cả mặc định bật.

Chi tiết từng điểm:
- Zakat chỉ tính khi user sửa một ô trong lần mở này và tài sản ròng > 0. Giá trị lưu từ lần trước không tính.
- Fasting không tính thao tác xoá ("Not fasted").

Kết quả thử trên emulator (bản release): ghi một ngày nhịn chay rồi thoát về Home cho ra `ad_opportunity placement=inter_fasting_logged result=free_hours`. Quảng cáo bị chặn đúng theo luật 24h đầu. Zakat, Gallery và tải audio dùng cùng cơ chế nhưng chưa thử tay.
