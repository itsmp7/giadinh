# Hướng dẫn đồng bộ nhiều điện thoại & máy tính (Miễn phí)

Thư mục `gia-dung-nha-minh` gồm:
- `index.html` — Web tra giá & tính tiền hoàn chỉnh (có hình ảnh mặt hàng, dùng tốt cả máy tính & điện thoại).
- `manifest.json` — Giúp điện thoại "Thêm vào màn hình chính" giống ứng dụng riêng.
- `supabase-setup.sql` — File tạo bảng cơ sở dữ liệu miễn phí trên Supabase.

Làm theo 3 bước sau (khoảng 3–5 phút) là cả nhà dùng chung một bảng giá, máy này thêm món hoặc đổi giá thì máy kia tự cập nhật trong vài giây:

---

## Bước 1: Tạo cơ sở dữ liệu miễn phí trên Supabase
1. Truy cập https://supabase.com và đăng nhập (có thể dùng tài khoản Google / GitHub).
2. Bấm **New project** → đặt tên (ví dụ `gia-dung-nha-minh`), đặt mật khẩu database, chọn vùng gần Việt Nam (như **Singapore**) rồi bấm **Create new project**.
3. Ở menu bên trái, mở **SQL Editor** → **New query**.
4. Mở file `supabase-setup.sql`, **copy toàn bộ** dán vào đó rồi bấm **Run**. Thấy báo `Success` là xong!
5. Vào **Project Settings** → **API** (hoặc **Connect**) và lưu lại 2 thông tin:
   - **Project URL** (dạng `https://xxxxxxx.supabase.co`)
   - **Anon / Publishable Key** (khóa công khai, **KHÔNG** dùng `service_role` key!)

---

## Bước 2: Đưa web lên mạng (miễn phí, có link HTTPS cho điện thoại)
Chọn **1 trong 2** cách nhanh nhất:
- **Cách nhanh nhất (Netlify Drop):**
  1. Vào https://app.netlify.com/drop
  2. Kéo thả cả thư mục `gia-dung-nha-minh` vào.
  3. Bạn sẽ nhận được ngay 1 đường link dạng `https://ten-web.netlify.app` để mở trên cả máy tính lẫn điện thoại.
- **Hoặc GitHub Pages / Cloudflare Pages:** Đưa `index.html` và `manifest.json` lên repo rồi bật Pages.

---

## Bước 3: Kết nối các máy trong gia đình
1. Mở đường link web vừa tạo trên máy tính hoặc điện thoại đầu tiên.
2. Bấm nút **`Trên máy`** (góc trên bên phải) để mở bảng **Đồng bộ nhiều máy & điện thoại**.
3. Nhập:
   - **Mã gia đình:** ví dụ `nha-minh` (mọi máy dùng chung mã này).
   - **Supabase Project URL** và **Anon / Publishable Key** lấy ở Bước 1.
4. Bấm **`Kết nối & Đồng bộ`**. Lần đầu web sẽ tự đẩy danh sách mặt hàng hiện có lên đám mây.
5. Bấm **`Chép link nối nhanh ĐT`** rồi gửi riêng vào **nhóm Zalo gia đình**.
   - Người nhà trên điện thoại chỉ cần **bấm vào link đó** là web tự động kết nối và tải đủ bảng giá + hình ảnh!

> **Lưu ý bảo mật:** Chỉ gửi link nối nhanh trong nhóm riêng của gia đình, không đăng công khai lên mạng xã hội vì ai có link sẽ chỉnh được bảng giá.

---

## Mẹo dùng trên điện thoại cho tiện
- **iPhone (Safari):** Mở link web → bấm nút **Chia sẻ (Share)** → **Thêm vào MH chính**.
- **Android (Chrome):** Mở link web → bấm dấu **⋮** → **Cài đặt ứng dụng / Thêm vào màn hình chính**.
- **Chụp ảnh mặt hàng:** Khi thêm/sửa món, bấm **Chọn / Chụp ảnh** → chọn mở **Máy ảnh** chụp trực tiếp sản phẩm, web sẽ tự nén nhỏ (~15–35 KB) nên tải cực nhanh cả khi dùng 4G.
- **Tùy chọn lưu ảnh tách riêng lên Supabase Storage:** Mặc định không cần bật vẫn đồng bộ ảnh bình thường. Nếu sau này danh sách có hơn vài trăm ảnh lớn, bạn có thể tạo bucket tên `gia-dung-images` (bật **Public**), chạy phần SQL cuối trong `supabase-setup.sql`, rồi tick ô **Lưu ảnh lên Storage** trong mục Đồng bộ.
