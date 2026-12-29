-- ============================================================
-- TIỆM GIA DỤNG NHÀ MÌNH — CẤU TRÚC DỮ LIỆU SUPABASE
-- Cách dùng: Mở Supabase Dashboard -> SQL Editor -> New query
-- Dán toàn bộ nội dung file này vào rồi bấm "Run".
-- ============================================================

-- 1. Bảng lưu danh sách mặt hàng & hình ảnh
CREATE TABLE IF NOT EXISTS public.gia_dung_items (
  id TEXT PRIMARY KEY,
  family_code TEXT NOT NULL DEFAULT 'nha-minh',
  name TEXT NOT NULL,
  category TEXT NOT NULL DEFAULT 'other',
  unit TEXT NOT NULL DEFAULT 'cái',
  price INTEGER NOT NULL DEFAULT 0,
  note TEXT NOT NULL DEFAULT '',
  image_url TEXT NOT NULL DEFAULT '',
  deleted BOOLEAN NOT NULL DEFAULT FALSE,
  created_at BIGINT NOT NULL DEFAULT (EXTRACT(EPOCH FROM NOW()) * 1000)::BIGINT,
  updated_at BIGINT NOT NULL DEFAULT (EXTRACT(EPOCH FROM NOW()) * 1000)::BIGINT
);

CREATE INDEX IF NOT EXISTS idx_gia_dung_items_family
  ON public.gia_dung_items (family_code, updated_at DESC);

-- 2. Bảng lưu lịch sử phiếu tính tiền
CREATE TABLE IF NOT EXISTS public.gia_dung_bills (
  id TEXT PRIMARY KEY,
  family_code TEXT NOT NULL DEFAULT 'nha-minh',
  lines JSONB NOT NULL DEFAULT '[]'::jsonb,
  subtotal INTEGER NOT NULL DEFAULT 0,
  discount_amount INTEGER NOT NULL DEFAULT 0,
  total INTEGER NOT NULL DEFAULT 0,
  total_qty NUMERIC NOT NULL DEFAULT 0,
  deleted BOOLEAN NOT NULL DEFAULT FALSE,
  created_at BIGINT NOT NULL DEFAULT (EXTRACT(EPOCH FROM NOW()) * 1000)::BIGINT,
  updated_at BIGINT NOT NULL DEFAULT (EXTRACT(EPOCH FROM NOW()) * 1000)::BIGINT
);

CREATE INDEX IF NOT EXISTS idx_gia_dung_bills_family
  ON public.gia_dung_bills (family_code, created_at DESC);

-- 3. Phân quyền truy cập cho app gia đình (dùng Anon/Publishable Key + family_code)
ALTER TABLE public.gia_dung_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gia_dung_bills ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "family_items_all" ON public.gia_dung_items;
CREATE POLICY "family_items_all"
  ON public.gia_dung_items
  FOR ALL
  TO anon, authenticated
  USING (true)
  WITH CHECK (true);

DROP POLICY IF EXISTS "family_bills_all" ON public.gia_dung_bills;
CREATE POLICY "family_bills_all"
  ON public.gia_dung_bills
  FOR ALL
  TO anon, authenticated
  USING (true)
  WITH CHECK (true);

-- ============================================================
-- TÙY CHỌN: Nếu muốn lưu ảnh tách riêng lên Supabase Storage
-- (Không bắt buộc vì web đã tự nén ảnh rất gọn để lưu trực tiếp)
-- 1. Vào Storage -> New bucket -> Tên: gia-dung-images -> Bật "Public bucket"
-- 2. Chạy đoạn SQL bên dưới để cho phép tải/xem ảnh:
-- ============================================================
-- DROP POLICY IF EXISTS "gia_dung_images_select" ON storage.objects;
-- CREATE POLICY "gia_dung_images_select"
--   ON storage.objects FOR SELECT TO anon, authenticated
--   USING (bucket_id = 'gia-dung-images');
--
-- DROP POLICY IF EXISTS "gia_dung_images_insert" ON storage.objects;
-- CREATE POLICY "gia_dung_images_insert"
--   ON storage.objects FOR INSERT TO anon, authenticated
--   WITH CHECK (bucket_id = 'gia-dung-images');
--
-- DROP POLICY IF EXISTS "gia_dung_images_update" ON storage.objects;
-- CREATE POLICY "gia_dung_images_update"
--   ON storage.objects FOR UPDATE TO anon, authenticated
--   USING (bucket_id = 'gia-dung-images');
