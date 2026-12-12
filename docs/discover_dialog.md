# Dialog khám phá tính năng

Mỗi lần mở app, Home hiện một dialog về **một** tính năng, với câu chữ hợp với
giờ đang mở. Nút "Khám phá" mở tính năng đó, "Để sau" đóng lại. Code:
`lib/features/discover/`. Tắt từ xa: Remote Config `discover_dialog_on_off`
(mặc định bật).

## Chọn nội dung

Chủ đề theo giờ được ưu tiên, mỗi chủ đề tối đa một lần một ngày. Hết thì tới
chủ đề chung lâu chưa hiện nhất, nên hai lần mở liền nhau không trùng.

| Chủ đề | Khi nào | Mở |
| --- | --- | --- |
| Ramadan | tháng 9 Hijri | Ramadan |
| Sắp tới giờ cầu nguyện | 40 phút trước giờ | Qibla |
| Vừa qua giờ cầu nguyện | 40 phút sau giờ | Tasbih |
| Thứ Sáu | Fajr tới Maghrib | Quran |
| Buổi sáng | Fajr tới Dhuhr | Azkar |
| Buổi chiều tối | Asr tới Isha | Azkar |
| Trước khi ngủ | Isha tới 1 giờ sáng | Azkar |
| Khuya | 1 giờ sáng tới Fajr | Quran |
| Nhịn chay mai (T2, T5) | CN, T4 sau Asr, ngoài Ramadan | Nhịn chay |
| Quran, 99 tên, Tasbih, Khatm, Thư viện, Lịch | mọi lúc | chính nó |

Chưa biết vị trí thì dùng giờ đồng hồ thông thường và không nhắc tới giờ cầu
nguyện nào.

## Mỗi lần mở chỉ một dialog

1. Lời nhắc vị trí, cập nhật, quyền hiện màn adhan, widget: có thì dialog này
   nhường, cả ở phiên ngay sau onboarding.
2. Dialog tặng lượt quay (lần đầu vào Home trong ngày): có thì dialog này nhường.
3. Thông điệp trong ngày: một lần mở mỗi ngày.
4. Còn lại: dialog khám phá. Hiện sau khi quảng cáo native ở Home đã đóng.

Analytics: `discover_dialog_show` (topic), nút `discover/open`.

## Ca kiểm thử (`test/features/discover/`)

| Số | Kiểm gì |
| --- | --- |
| D1 | Sáng, trưa, chiều, tối, khuya ra đúng chủ đề |
| D2 | Quét cả ngày: không có lời buổi sáng vào buổi tối hay ngược lại |
| D3 | Gọi đúng tên giờ sắp tới hoặc vừa qua |
| D4 | Thứ Sáu tới Maghrib; nhịn chay vào tối hôm trước, không có trong Ramadan |
| D5 | Chưa có giờ cầu nguyện thì không nhắc tên giờ |
| D6 | Chủ đề theo giờ trước, rồi mỗi lần mở một chủ đề mới |
| D7 | Thông điệp trong ngày chỉ chiếm một lần mở |
| D8 | Mọi chủ đề vừa máy nhỏ, chữ to |
