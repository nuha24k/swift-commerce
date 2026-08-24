# Design System — "Apple Store Style" E-Commerce App

Dokumen ini adalah panduan desain lengkap yang dipakai sebagai referensi/system prompt saat prompting AI (Claude Code, Cursor, dll) untuk membangun UI aplikasi e-commerce di Swift/SwiftUI, dengan bahasa visual meniru Apple Store (apple.com/store & App Store).

Cara pakai: tempel bagian relevan dari file ini ke prompt kamu, atau lampirkan seluruh file dan bilang "ikuti design.md ini".

---

## 1. Prinsip Desain (Design Philosophy)

Apple's design berdiri di atas 3 pilar utama (dari Apple HIG):

1. **Clarity** — Teks jelas terbaca di semua ukuran, ikon presisi, elemen fungsional dijelaskan lewat bentuk bukan dekorasi. Negative space (whitespace) adalah elemen desain, bukan ruang kosong yang harus diisi.
2. **Deference** — UI tidak boleh bersaing dengan konten. Warna, gradient, bayangan dipakai seminimal mungkin. Produk (foto/video) adalah bintang utama, chrome UI minimal.
3. **Depth** — Layer visual dan gerakan yang realistis memberi hirarki dan makna. Transisi halus antar state, bukan potongan kasar.

Aturan turunan yang harus dipegang AI saat generate kode:
- **Jangan** pakai warna gradasi mencolok, shadow tebal, atau border tebal ala Material Design.
- **Jangan** memenuhi layar dengan elemen — beri ruang bernapas (generous padding/margin).
- Satu layar = satu fokus utama. Hierarki visual lewat ukuran font & spacing, bukan banyak warna.
- Gunakan native SwiftUI components & modifiers sebisa mungkin (jangan reinvent button/list dari nol).

---

## 2. Typography

### 2.1 Font
- Font wajib: **SF Pro** (SF Pro Display untuk headline besar, SF Pro Text untuk body/UI kecil). Ini font system default iOS, jadi **tidak perlu import font apapun** — cukup pakai `.font(.system(...))` atau `.font(.largeTitle)`, dll. SwiftUI otomatis pakai SF Pro.
- Untuk angka/harga yang butuh alignment rapi (tabular), pakai `.monospacedDigit()`.
- Jangan pakai custom font (Poppins, Roboto, dsb) — ini yang bikin app "kerasa Apple" atau tidak.

### 2.2 Type Scale (pakai Dynamic Type / semantic styles bawaan)
Gunakan text style semantik SwiftUI, JANGAN hardcode angka `pt`:

| Semantic Style | SwiftUI Modifier | Pemakaian |
|---|---|---|
| Large Title | `.largeTitle` (34pt, bold) | Judul halaman utama (nav bar besar, "Store", "Bag") |
| Title 1 | `.title` (28pt) | Judul section besar |
| Title 2 | `.title2` (22pt) | Nama produk di halaman detail |
| Title 3 | `.title3` (20pt) | Sub-header |
| Headline | `.headline` (17pt semibold) | Nama produk di card/list, label penting |
| Body | `.body` (17pt regular) | Paragraf deskripsi |
| Callout | `.callout` (16pt) | Teks sekunder penting |
| Subheadline | `.subheadline` (15pt) | Harga di card, metadata |
| Footnote | `.footnote` (13pt) | Disclaimer, syarat & ketentuan |
| Caption | `.caption` / `.caption2` (12/11pt) | Label kecil, badge |

### 2.3 Aturan Font Weight
- Nama produk / harga besar → `.fontWeight(.semibold)` atau `.bold`
- Body text → `.regular` (default)
- Jangan pernah pakai `.black` atau `.heavy` kecuali untuk angka promo besar (misal "Rp 500.000 OFF").
- Aktifkan **Dynamic Type support** penuh (jangan `.fixedSize()` pada teks) supaya accessibility (Larger Text) tetap jalan — ini prinsip HIG yang sering dilupakan.

### 2.4 Letter & Line Spacing
- Biarkan default SF Pro tracking, jangan custom `kerning` kecuali untuk all-caps label kecil (`.tracking(0.5)` untuk caption uppercase seperti "NEW" atau "BEST SELLER").
- Line spacing paragraf deskripsi: default `.lineSpacing(4)` cukup untuk keterbacaan gaya Apple.

---

## 3. Warna (Color System)

**Prinsip utama: pakai Semantic Colors bawaan iOS, JANGAN hardcode hex.** Ini otomatis membuat app support Dark Mode dan sesuai standar Apple.

### 3.1 Warna Sistem Wajib Dipakai
```swift
Color.primary          // teks utama (hitam di light, putih di dark)
Color.secondary        // teks sekunder / caption
Color(.systemBackground)        // background utama layar
Color(.secondarySystemBackground) // background card/section
Color(.tertiarySystemBackground)
Color(.systemGroupedBackground) // untuk list bergaya Settings
Color(.separator)      // garis pembatas tipis
Color(.systemGray6)    // background field/search bar
```

### 3.2 Accent Color (Brand Color)
- Apple pakai **Apple Blue `#0071E3`** untuk link, button, harga promo, dan CTA di apple.com/store.
- Untuk App Store style (list produk), accent-nya biru sistem default `Color.accentColor` / `Color.blue`.
- **Rekomendasi:** set 1 warna accent brand kamu sendiri di Asset Catalog (`AccentColor`), dipakai konsisten untuk:
  - Tombol utama ("Beli", "Tambah ke Keranjang")
  - Harga (opsional — Apple sebenarnya pakai `.primary` untuk harga, biru hanya untuk CTA/link)
  - Selected state (tab bar aktif, toggle)

### 3.3 Warna Fungsional
| Fungsi | Warna |
|---|---|
| Sukses / stok tersedia | `Color.green` |
| Warning / stok terbatas | `Color.orange` |
| Error / habis / gagal bayar | `Color.red` |
| Badge diskon | `Color.red` (teks putih) atau accent |

### 3.4 Dark Mode
- **Wajib** semua screen tested di Dark Mode. Karena pakai semantic color di atas, ini otomatis, tapi tetap cek kontras foto produk di background gelap (biasanya foto produk Apple pakai background putih polos yang perlu card putih meski app dalam dark mode — lihat section 6).

---

## 4. Layout, Spacing & Grid

### 4.1 Spacing Scale
Apple pakai kelipatan 4pt/8pt. Gunakan skala konsisten ini di semua padding/spacing:

```
4pt   → spacing micro (antara ikon & label kecil)
8pt   → spacing dalam komponen (padding button kecil)
12pt  → spacing dalam card
16pt  → padding standar tepi layar (paling sering dipakai)
20pt  → spacing antar card dalam grid
24pt  → spacing antar section
32pt+ → spacing besar antar section utama / hero
```

- Padding horizontal default layar: **16pt** dari tepi (standar iOS), untuk halaman landing/hero besar bisa 20–24pt.
- Corner radius:
  - Card produk: `16` – `20`
  - Button besar (pill/rounded rect): `12` – `14`, atau full pill (`Capsule()`) untuk CTA promo
  - Image thumbnail kecil: `8`–`10`
  - Sheet/modal: iOS otomatis pakai `~16` (jangan override kecuali perlu)

### 4.2 Grid Produk
- Grid 2 kolom untuk `LazyVGrid` di iPhone (potrait), 3–4 kolom di iPad.
- Gunakan `GridItem(.adaptive(minimum: 160))` supaya responsive otomatis di berbagai ukuran layar.
- Spacing antar grid item: 16–20pt.

### 4.3 Safe Area & Navigation
- Selalu hormati safe area, jangan pakai `.ignoresSafeArea()` kecuali untuk hero image full-bleed di halaman detail produk.
- Pakai **Large Title Navigation** (`navigationBarTitleDisplayMode(.large)`) di halaman utama/kategori, collapse ke inline saat scroll — ini signature look "App Store" tab.

---

## 5. Komponen (Component Patterns)

### 5.1 Tab Bar (Bottom Navigation)
Ikuti pola App Store: 5 tab maksimal, ikon SF Symbols + label singkat.
```
Today | Store/Shop | Search | Bag/Cart | Profile
```
- Pakai native `TabView`, jangan custom tab bar dari nol.
- Ikon aktif: filled SF Symbol variant. Ikon nonaktif: outline variant.

### 5.2 Navigation Bar
- Large title di halaman induk, collapse jadi small title saat scroll (native behavior `NavigationStack`).
- Search bar terintegrasi di bawah large title (`.searchable()` modifier), bukan search bar custom.

### 5.3 Product Card
Struktur card produk gaya Apple Store:
```
┌─────────────────────┐
│                      │   ← foto produk, background putih/netral polos,
│    [Product Image]   │     object padding besar (produk tidak full-bleed)
│                      │
├─────────────────────┤
│ Nama Produk (headline, semibold)
│ Deskripsi singkat (subheadline, secondary color)
│ Rp 15.999.000 (subheadline/body, semibold)
└─────────────────────┘
```
- Background card: putih/`systemBackground` dengan corner radius 16-20, TANPA shadow tebal — kalau perlu shadow, pakai sangat tipis (`radius: 8, opacity: 0.05`).
- Foto produk selalu di-crop rapi (`.aspectRatio(contentMode: .fit)`), jangan `.fill` yang crop paksa bagian produk.

### 5.4 Halaman Detail Produk (Product Page)
Ini elemen paling penting untuk "berasa Apple":
1. **Hero image besar** produk (bisa carousel swipe antar warna/varian), background netral (putih/abu sangat muda), full width.
2. **Color/variant picker** — lingkaran kecil menampilkan warna sebenarnya, dengan ring accent saat selected.
3. **Nama produk (title2, semibold) + harga (title3)** langsung di bawah hero.
4. **Storage/config picker** (kalau relevan) — pakai segmented card style, bukan dropdown biasa.
5. **CTA button** full-width, rounded, warna accent, teks "Tambah ke Keranjang" / "Beli Sekarang" — sticky di bottom saat scroll (opsional, gaya Apple modern).
6. **Deskripsi & spesifikasi** di bawah — pakai section dengan headline + body text, banyak whitespace, foto ilustrasi feature di antara paragraf (mirip halaman produk apple.com yang scroll storytelling).
7. Section "You may also like" di paling bawah — horizontal scroll card produk terkait.

### 5.5 Buttons
| Jenis | Style |
|---|---|
| Primary CTA | Full width atau pill, background accent color, teks putih, `.fontWeight(.semibold)`, corner radius besar/capsule |
| Secondary | Outline / `.bordered`, tanpa fill |
| Tertiary / Link | Teks biru saja, tanpa background, dipakai untuk "Lihat semua", "Pelajari lebih lanjut" |
- Gunakan native `Button` dengan `.buttonStyle(.borderedProminent)` / `.bordered` sebagai basis, custom seperlunya saja.

### 5.6 List (Cart, Order History, Settings)
- Pakai `List` native dengan `.listStyle(.insetGrouped)` — ini yang bikin app langsung terasa "iOS asli" ala Settings/App Store account page.

---

## 6. Imagery (Fotografi Produk)

Ini sering jadi pembeda terbesar antara app "kerasa Apple" vs tidak:

- **Background foto produk selalu netral**: putih polos, abu sangat muda, atau gradient soft studio lighting. Jangan foto produk dengan background ramai/lifestyle di halaman katalog.
- Produk difoto dengan **pencahayaan studio konsisten**, shadow halus di bawah produk (bukan hard shadow).
- Gunakan padding cukup di sekitar produk dalam frame — jangan produk mepet ke tepi.
- Untuk video/animasi produk (opsional tingkat lanjut): auto-play muted loop pendek menunjukkan rotasi 360° produk, seperti halaman iPhone/Watch di apple.com.

---

## 7. Ikon (Iconography)

- **Selalu pakai SF Symbols**, jangan custom icon set kecuali untuk logo brand sendiri.
- Konsisten weight: pakai `.regular` atau `.medium` di seluruh app, jangan campur.
- Ikon kategori produk bisa pakai SF Symbols relevan (`bag`, `shippingbox`, `creditcard`, `heart`, `star`) dengan style `.fill` untuk state aktif.

---

## 8. Motion & Interaction

- Transisi antar halaman: pakai native `NavigationStack` push/pop (jangan custom transition kecuali untuk modal khusus).
- Animasi state change: `.animation(.easeInOut(duration: 0.25), value: ...)` — Apple selalu pakai easing halus, durasi pendek (200–350ms), tidak ada bounce berlebihan kecuali untuk micro-interaction kecil (misal tombol "add to cart" sedikit scale saat tap).
- Haptic feedback: gunakan `UIImpactFeedbackGenerator` (`.light`/`.medium`) saat user menambah ke keranjang atau memilih varian — detail kecil ini sangat "Apple".
- Pull-to-refresh & scroll behavior: gunakan native `.refreshable {}`, jangan custom.

---

## 9. Accessibility (Wajib, bukan opsional)

- Semua teks harus scale dengan Dynamic Type (hindari `.fixedSize`).
- Kontras warna minimal WCAG AA — cek terutama teks di atas foto produk (pakai overlay gradient tipis kalau perlu).
- Semua tombol & image punya `.accessibilityLabel()` yang deskriptif.
- Dukung VoiceOver untuk navigasi antar produk & varian.

---

## 10. Checklist Cepat Sebelum Generate Kode (untuk AI prompt)

Saat prompting AI, sertakan reminder singkat ini di akhir prompt:

```
- Gunakan SF Pro (font system default), jangan custom font
- Gunakan semantic text style (.headline, .body, dst), bukan angka pt manual
- Gunakan semantic color (.primary, Color(.systemBackground), dst), bukan hex hardcode
- Spacing kelipatan 4/8pt, padding tepi layar 16pt
- Corner radius besar (16-20) untuk card, minim shadow
- Foto produk selalu background netral, banyak whitespace
- Native components: NavigationStack, List(.insetGrouped), TabView, .searchable()
- Animasi halus 200-350ms easeInOut, tidak ada efek berlebihan
- Support Dark Mode & Dynamic Type otomatis
```

---

## 11. Referensi Resmi
- Apple Human Interface Guidelines: https://developer.apple.com/design/human-interface-guidelines
- SF Symbols app (download dari Apple Developer) untuk browse ikon
- Apple Store app & apple.com/store sebagai referensi visual langsung