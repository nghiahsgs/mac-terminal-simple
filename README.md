# mac-terminal-simple 🖥️

Setup Terminal.app mặc định của macOS — đơn giản, không cài thêm gì cả (không oh-my-zsh, không starship). Một profile duy nhất: **Clear Dark** — nền tối mờ trong nhẹ, chữ xám sáng.

Dùng để replicate lên máy khác: cài 1 file `.terminal` là xong.

## 1. Profile terminal: `Clear Dark`

Đây là profile tự tạo (không phải profile built-in của Apple), đặt làm **Default + Startup profile**:

- **Nền**: navy-xám đậm (`~#191D27`) với **opacity 84%** → nền mờ trong nhẹ, đẹp
- **Blur**: `0.25` (nền behind cửa sổ được làm mờ) — inactive window cũng `0.25`
- **Chữ**: xám sáng `#E0E0E0`
- **Font**: để mặc định của Terminal (SF Mono), không đổi
- Full ANSI palette + màu selection/cursor đi kèm trong file `.terminal`
- Window size: ~120 cột × 30 dòng (theo profile)

## 2. Cài đặt

### Cách 1 — Script (khuyên dùng)

```bash
git clone git@github.com:nghiahsgs/mac-terminal-simple.git
cd mac-terminal-simple
./install.sh
```

Script sẽ:
1. Import profile `Clear Dark` vào Terminal.app
2. Set `Clear Dark` làm Default + Startup profile
3. Xong → tắt mở lại Terminal để thấy kết quả

### Cách 2 — Thủ công (double-click)

1. Download `Clear Dark.terminal`, **double-click** → Terminal hỏi import → **Import**
2. Terminal → **Settings…** (⌘,) → **Profiles** → chọn `Clear Dark` → **Default** (và nút ⋯ → chọn dùng làm startup profile)
3. Tắt mở lại Terminal

## 3. Gỡ

Terminal → Settings… → Profiles → chọn `Clear Dark` → nút **−** để xóa profile.

## 4. Notes

- File `Clear Dark.terminal` là format export chuẩn của Terminal.app (Settings → Profiles → Export), mở được trên mọi máy macOS gần đây.
- Nếu muốn nền **đục hoàn toàn**: Settings → Profiles → `Clear Dark` → Window → kéo "Background image/translucency" về trái hết, hoặc đổi `BackgroundBlur`/alpha trong file.
- Tip cho dev chạy nhiều AI CLI (Claude Code…): thêm `ulimit -n 65536` vào `~/.zshrc` để nâng file-descriptor limit (macOS default 256 là thấp).
