# Vòng quay quà tặng

Mục đích: khuyến khích xem quảng cáo có thưởng (rewarded). Luôn hiện ở mọi bản build, **chỉ ẩn khi đã mua Premium**; từ 2026-12-13 không còn công tắc Remote Config.

## 1. Luật

| Nguồn | Nhận | Giới hạn |
|---|---|---|
| Ngày đầu tiên có vòng quay | 3 lượt quay | Chỉ trong ngày đó |
| Miễn phí | 1 lượt quay | 1/ngày từ ngày thứ hai, không cộng dồn |
| Xem hết 1 quảng cáo | 10 điểm cố định + 1 lượt quay | 5/ngày (`points_ads_per_day`), lượt chưa quay giữ sang ngày sau |

| Ô | 5 điểm | 10 điểm | 20 điểm | 100 điểm | +1 lượt quay | Giao diện 1 ngày | Giao diện 3 ngày | Hạt tasbih 3 ngày |
|---|---|---|---|---|---|---|---|---|
| Tỉ lệ | 25% | 22% | 13% | 1% | 15% | 12% | 4% | 8% |

- Không có ô trống. Giao diện và hạt tasbih là một món ngẫu nhiên người dùng chưa mở; đã mở hết thì nhận 20 điểm.
- Món được tặng dùng thử qua `SkinController.startTrial(key, giftFor:)`, hết hạn tự về món cũ.
- Không bán lượt, không dùng điểm mua lượt, quà không đổi ra tiền.
- Kim luôn dừng giữa ô. Không làm hiệu ứng "suýt trúng".
- Bảng tỉ lệ mở bằng nút (i) cạnh số điểm, xem được trước khi xem quảng cáo (chủ app bỏ bảng khỏi màn 2026-12-13; AdMob yêu cầu công khai tỉ lệ nên **không** bỏ nút này: https://support.google.com/admob/answer/7313578).
- Vòng quay thay nhiệm vụ "Xem quảng cáo 15 điểm", không chạy song song.

## 2. Luồng

```
Home > dialog tặng lượt (lần đầu vào Home trong ngày) > "Quay ngay" > màn Vòng quay
Home > nút vòng quay nhỏ (hàng địa điểm, cạnh chuỗi ngày) > màn Vòng quay

Màn Vòng quay: một nút chính, theo thứ tự
  còn lượt        > "Quay"          > chốt + lưu kết quả > vòng quay chạy > hiện quà > cộng số dư trên màn
  hết lượt, còn QC > "Xem quảng cáo" > xem hết > lưu 10 điểm + 1 lượt > nút thành "Quay"
                                     > đóng sớm > không nhận gì, nút giữ nguyên
                                     > chưa có QC > "Quảng cáo chưa sẵn sàng"
  hết cả hai      > "Hẹn bạn ngày mai" (nút mờ)
```

- Kết quả được lưu trước khi vòng quay chạy: tắt app giữa chừng không mất quà và không quay lại được.
- Phần thưởng quảng cáo được lưu ngay khi SDK báo, không chờ đóng quảng cáo. Sau quảng cáo **không** có màn ăn mừng (dễ hiểu nhầm là kết quả quay): nút đổi thành "Quay" và chờ người dùng bấm.
- Quảng cáo chỉ tải khi sắp cần tới (lượt cuối bắt đầu quay, hoặc vào màn mà đã hết lượt) để không kéo show rate xuống.
- Không tự bật quảng cáo, không đặt ở màn cầu nguyện hay Quran.

## 3. UI

Từ trên xuống: thanh tiêu đề / số điểm / vòng quay / dòng trạng thái / nút chính. Dưới cùng là native thu gọn (`ScreenAds.giftWheel`, dùng chung unit `native_home`): trang kết thúc phía trên nó nên không che nút quay, vòng quay tự thu nhỏ theo chỗ còn lại; đóng native thì banner thay vào.

Tiếng: mỗi lượt quay tạo một file âm thanh có tiếng "tạch" đúng lúc từng vạch qua kim (`wheel_ticks.dart`), thưa dần khi vòng quay chậm lại; thoát màn thì ngừng. Trúng điểm hoặc lượt quay: màn ăn mừng. Trúng giao diện hoặc hạt: `WheelPrizeDialog`.

Vòng quay (`gift_wheel.dart`, vẽ bằng code, không có ảnh): mỗi ô là một vòm mihrab có một icon phần thưởng (xu vàng; vòng quay nhỏ; điện thoại có nền thánh đường; chuỗi tasbih) với huy hiệu đỏ nhỏ ở góc ghi số điểm, số lượt hoặc số ngày, nền lưới girih; viền vàng có hoa văn đan và 24 đèn sao tám cánh nháy cả khi đứng yên, nhanh hơn khi quay; tâm là sao khatam với trăng lưỡi liềm; kim là giọt hồng ngọc. Ngọc lục và lam cho ô thường, đỏ cho ô 100. Chỉ đĩa quay, viền và kim đứng yên. Không dùng chữ Quran hay tên Allah trên vòng quay.
Vòng quay luôn màu vàng, phần còn lại theo skin. Tắt hiệu ứng chuyển động trong máy thì hiện kết quả luôn.

### Nút trên Home (`gift_wheel_button.dart`)

Đặt ở cuối hàng địa điểm, thẳng cột với nút Premium phía trên (chuỗi ngày đã chuyển xuống thẻ "Hôm nay đã cầu nguyện"): thấy ngay khi mở app mà không phải cuộn, không đè lên giờ cầu nguyện. Đã bỏ qua: thanh trên cùng (đã có 3 nút, máy hẹp sẽ mất chữ tên app), nút nổi góc dưới (che nội dung, sát quảng cáo nên dễ bấm nhầm, trái chính sách AdMob), ô trong Công cụ (phải bỏ một công cụ ra), thẻ lớn (đẩy công cụ xuống dưới).
Còn lượt: phát sáng, có số lượt, quay 1 vòng khi mở Home hoặc quay lại app, không lặp. Hết lượt: chỉ còn icon. Ẩn khi vòng quay tắt và với Premium. Thoát vòng quay về Home không có interstitial.

## 4. Dialog tặng lượt quay (`wheel_greeting_dialog.dart`, quyết định của chủ app 2026-12-12)

- Hiện 1 lần/ngày, lần đầu vào Home. Ngày đầu: "Bạn có 3 lượt quay may mắn"; các ngày sau: "Bạn được cộng 1 lượt quay". Nút "Quay ngay" và "Để sau".
- App để mở qua đêm: hiện khi quay lại Home trong ngày mới.
- Thứ tự lúc mở app: quảng cáo mở app, paywall, cập nhật, dialog này, rồi mới tới native của Home và các lời nhắc khác. Chúng chờ dialog đóng, không chồng lên nhau.
- Không hiện: Premium, đã dùng hết lượt miễn phí, đang offline, đang có màn adhan hoặc màn khác ở trên (lần sau thử lại).
- Không mở sau khi đánh dấu cầu nguyện: lúc đó đã có popup kèm quảng cáo x2.

## 5. Remote Config

| Key | Mặc định | Nghĩa |
|---|---|---|
| `points_ads_per_day` | 0 | Số quảng cáo đổi điểm mỗi ngày. 0 = mặc định: 3 cho nhiệm vụ, 5 cho vòng quay |

**Event Firebase**

| Event | Tham số | Nghĩa |
|---|---|---|
| `gift_wheel_open` | `source`: `home_button` (nút ở Home) / `greeting` (dialog tặng lượt) | Mỗi lần mở màn vòng quay. Cột Total users = số người đã vào màn |
| `screen_view` | `screen_name = gift_wheel`, `source` | Cùng lượt mở, cho báo cáo Pages and screens |
| `button_tap` | `screen = wheel`, `button = spin` / `ad` | Bấm Quay / Xem quảng cáo |

Theo dõi `ad_revenue` và `rewarded_close` theo `placement`, quay lại ngày 7, mua Premium. Điểm: `points_earned` với task `wheel_ad`, `wheel_free`, `wheel_ad_spin`.

## 6. Test case

Cột Cách: **U** = test tự động logic, **W** = test tự động giao diện, **M** = thử tay trên máy.

### Lượt quay và ngày
| # | Tình huống | Kết quả đúng | Cách |
|---|---|---|---|
| S1 | Một ngày bình thường | Có 1 lượt miễn phí | U |
| S2 | Quay lượt miễn phí | Còn 0 lượt, cộng đúng điểm một lần | U |
| S3 | Hết lượt mà vẫn gọi quay | Không cộng gì | U |
| S4 | Sang ngày mới | Có lại 1 lượt miễn phí, số quảng cáo về 0 | U |
| S5 | Bỏ 3 ngày không quay | Vẫn chỉ 1 lượt miễn phí | U |
| S6 | Có cả lượt miễn phí và lượt quảng cáo | Dùng lượt miễn phí trước | U |
| S7 | Lượt quảng cáo chưa quay, sang ngày sau | Vẫn còn, cộng thêm lượt miễn phí | U |
| S8 | Chỉnh đồng hồ lùi rồi về lại | Không có thêm lượt | U |
| S9 | Đóng app mở lại | Giữ đúng lượt và số quảng cáo | U |

### Lượt tặng và dialog mỗi ngày
| # | Tình huống | Kết quả đúng | Cách |
|---|---|---|---|
| W1 | Ngày đầu tiên | Có 3 lượt; sang ngày sau còn 1, lượt dư không cộng dồn | U |
| W2 | Đã hiện dialog hôm nay | Không hiện lại, kể cả chỉnh đồng hồ lùi; ngày mai hiện lại | U |
| W3 | Đã quay hết lượt miễn phí trước khi dialog hiện | Không hiện | U |
| W4 | Đóng app mở lại | Nhớ số lượt và việc đã hiện | U |
| W5 | Dialog ngày đầu / ngày thường | Đúng câu và đúng số lượt | W |
| W6 | "Quay ngay" / "Để sau" / bấm ra ngoài | Mở vòng quay / đóng / đóng | W |
| W7 | Màn 320x568, chữ to 1.5 lần; tiếng Ả Rập | Không tràn | W |
| W8 | Mở app có paywall hoặc bản cập nhật | Dialog hiện sau khi chúng đóng, quảng cáo Home hiện sau dialog | M |
| W9 | Để app mở qua đêm rồi quay lại | Dialog hiện trên Home | M |

### Quảng cáo
| # | Tình huống | Kết quả đúng | Cách |
|---|---|---|---|
| A1 | Xem hết quảng cáo | +10 điểm, +1 lượt, vòng quay đứng yên, nút thành "Quay" | U, W |
| A2 | Xem đủ số quảng cáo trong ngày | Nút quảng cáo mất, hiện hẹn ngày mai | U, W |
| A3 | Đóng quảng cáo sớm | Không nhận gì, bấm xem lại được | W |
| A4 | Quảng cáo chưa tải được / mất mạng | Báo chưa sẵn sàng, không mất lượt | W |
| A5 | SDK báo thưởng sau khi đã đóng | Vẫn nhận đủ | W |
| A6 | SDK báo thưởng hai lần | Chỉ nhận một lần | W |
| A7 | Bấm nút xem quảng cáo liên tục | Chỉ mở một quảng cáo | W |
| A8 | Tắt quảng cáo từ xa | Chỉ còn lượt miễn phí, không có nút quảng cáo | W |
| A9 | Remote Config đặt 2 quảng cáo/ngày | Giới hạn đúng 2; đặt 0 thì 5 | U |
| A10 | Một quảng cáo có thưởng hiện rồi đóng | Giới hạn chung tính 1 lần, không phải 2 | U |

### Tỉ lệ
| # | Tình huống | Kết quả đúng | Cách |
|---|---|---|---|
| O1 | Tổng tỉ lệ | Đúng 100% | U |
| O2 | Chạy hết các số 0-99 | Mỗi ô nhận đúng số phần trăm đã ghi | U |
| O3 | Bảng sau nút (i) | Đúng với bảng dùng để quay | W |

### Giao diện
| # | Tình huống | Kết quả đúng | Cách |
|---|---|---|---|
| G1 | Quay xong | Kim chỉ đúng ô trúng (cả 8 ô) | U |
| G2 | Đang quay | Số dư chưa đổi, nút khóa | W |
| G3 | Bấm "Quay" hai lần nhanh | Chỉ dùng một lượt | W |
| G4 | Thoát giữa lúc quay | Không lỗi, điểm vẫn được cộng | W |
| G5 | Máy tắt hiệu ứng chuyển động | Hiện kết quả ngay | W |
| G6 | Màn 320x568, chữ to 1.5 lần; tiếng Ả Rập (phải sang trái) | Không tràn | W |
| G7 | Vòng quay bật | Nhiệm vụ "Xem quảng cáo" ẩn đi; tắt thì hiện lại | M |
| G8 | Người dùng Premium | Không thấy thanh điểm và vòng quay | M |
| G9 | Xem quảng cáo thật từ đầu tới cuối | Đúng A1, không có quảng cáo khác chen vào ngay sau | M |
| H1 | Home, còn 2 lượt | Nút có số 2, bấm mở vòng quay, trình đọc màn hình đọc số lượt | W |
| H2 | Mở Home khi còn lượt | Nút quay 1 vòng rồi dừng | W |
| H3 | Hết lượt | Mất số, nút vẫn còn | W |
| H5 | Mua Premium | Nút ẩn ngay | W |
| H6 | Thoát vòng quay về Home | Không có interstitial | M |

### Phần thưởng, đèn và tiếng
| # | Tình huống | Kết quả đúng | Cách |
|---|---|---|---|
| P1 | Trúng +1 lượt | Dùng 1, được lại 1, không cộng điểm | U |
| P2 | Trúng giao diện | Mở một giao diện đang khoá đúng số ngày | U |
| P3 | Trúng hạt tasbih | Mở một hạt đang khoá đúng số ngày | U |
| P4 | Đã mở hết | Nhận 20 điểm | U |
| P5 | Lượt vừa trúng | Dùng được ngay | U |
| P6 | Trúng giao diện trên màn | Dialog quà hiện, bấm dùng được | W |
| G10 | Vòng quay đứng yên | Đèn vẫn nháy | W |
| T1 | Một lượt quay | Mỗi vạch qua kim một tiếng, đúng lúc | U |
| T2 | File tiếng | Hợp lệ, im giữa các tiếng | U |
| T3 | Quay vài lượt liền, thoát giữa chừng | Tiếng khớp vòng quay, thoát thì ngừng | M |
