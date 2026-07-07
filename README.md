# CBAP — Luyện tập tương tác

Bộ câu hỏi ôn thi **CBAP (Certified Business Analysis Professional)** dạng scenario tiếng Anh, kèm giải thích tiếng Việt và đối chiếu **BABOK v3**. Kèm một web app tĩnh (một file HTML) để tự luyện: chọn đáp án → chấm ngay → xem giải thích.

> ⚠️ **Miễn trừ:** Đây là tài liệu tự soạn để **luyện tập cá nhân**, KHÔNG phải đề chính thức của IIBA. Nội dung được đối chiếu với BABOK v3; một số câu lấy từ nguồn luyện thi (ExamPrince demo) đã được **hiệu đính lại** theo BABOK khi phát hiện key sai (xem chú thích trong file).

## ✨ Tính năng app

- **99 câu**, phân theo **12 batch** (A–L) theo vùng kiến thức BABOK
- Chọn đáp án → **chấm ngay** + hiện giải thích tiếng Việt + tham chiếu Task/§ BABOK
- Lọc theo **batch**, **xáo trộn** câu, chế độ **thi thử** (tắt "chấm ngay")
- Thanh **tiến độ** + điểm (✓/✗), màn hình **kết quả**: % đúng, thống kê theo batch, danh sách **câu sai** để nhảy tới
- **▦ Danh sách** lưới nhảy nhanh · **📘 Bảng tra** cheat sheet · **🌗** dark/light
- **Lưu tiến độ** tự động trong trình duyệt (localStorage)
- Phím tắt: `A`–`D` / `1`–`4` chọn · `←` `→` chuyển câu · `M` đánh dấu

## 🚀 Dùng ngay

**Cách 1 — mở local:** tải repo về, mở `index.html` bằng trình duyệt (double-click). Chạy hoàn toàn offline.

**Cách 2 — GitHub Pages:** vào **Settings → Pages → Deploy from branch** (`main` / `root`). Sau vài phút truy cập:

```
https://<tên-github>.github.io/<tên-repo>/
```

## 📁 Cấu trúc

| File | Vai trò |
|------|---------|
| `index.html` | Web app tĩnh, **tự chứa** (đã nhúng sẵn nội dung câu hỏi). Mở là chạy. |
| `CBAP_luyen_tap.md` | **Nguồn** câu hỏi + đáp án + cheat sheet. File để chỉnh sửa. |
| `build.ps1` | Nhúng lại nội dung `.md` vào `index.html` sau khi sửa. |

## ✏️ Cập nhật câu hỏi

`index.html` nhúng sẵn nội dung `.md` để chạy offline. Khi sửa `CBAP_luyen_tap.md`, chạy lại:

```powershell
./build.ps1
```

Script sẽ đọc `CBAP_luyen_tap.md` và ghi đè phần dữ liệu trong `index.html`. Sau đó commit cả hai file.

> Lưu ý: nội dung `.md` không được chứa chuỗi literal `</script>`.

## 🗂️ 12 batch

| Batch | Vùng kiến thức |
|-------|----------------|
| A | NFR categories |
| B | Measure (8.1) vs Analyze (8.2) + chuỗi Ch.8 |
| C | Verify (7.2) / Validate (7.3) / Approve (5.5) + đặc tính chất lượng |
| D | Solution (8.3) vs Enterprise (8.4) Limitation |
| E | Trộn mô phỏng thi (Trace / Technique / Allocation / Prio / Need) |
| F | BA Planning & Governance |
| G | Classification & Validation (Assumption vs Constraint, FR/NFR) |
| H | RLCM · Techniques · Analysis · Risk |
| I | Assess Enterprise Limitations (8.4) — 4 element |
| J | Plan BA Information Management (3.4) — 6 element |
| K | Measure Solution Performance (8.1) — element, input/output, sampling |
| L | SMART business objectives (Define Future State 6.2) |

---

*BABOK® và CBAP® là nhãn hiệu của International Institute of Business Analysis™ (IIBA®). Repo này không liên kết hay được IIBA chứng thực.*