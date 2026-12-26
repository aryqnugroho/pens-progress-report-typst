# Template Laporan Progres Proyek Akhir PENS (Typst)

Template **Laporan Progres Proyek Akhir** untuk **Politeknik Elektronika Negeri Surabaya (PENS)** berbasis [Typst](https://typst.app) dengan ukuran **A4 satu sisi**. Tata letak, sampul, penomoran persamaan, format tabel, keterangan sumber, hingga struktur bab disusun mengikuti dokumen pedoman resmi `PROGRES PROYEK AKHIR` PENS.

Repo ini juga dilengkapi **aset logo PENS**, **contoh diagram vektor `.drawio` dan `.svg`**, serta **panduan kolaborasi dengan AI Agent** (skill [`humanizer-indonesia`](https://github.com/adhiprib/humanizer-indonesia.git), **Draw.io**, dan **Notion MCP**) agar laporan tetap mengalir, rapi, dan sesuai standar akademik tanpa kesan *AI slop*.

![Pratinjau Template Laporan Progres Proyek Akhir PENS](previews/preview-showcase.png)

---

## Pratinjau Halaman

| Sampul (`PROGRES PROYEK AKHIR`) | BAB 1 (`PENDAHULUAN`) |
| :---: | :---: |
| ![Sampul](previews/preview-cover.png) | ![Bab 1](previews/preview-bab1.png) |
| **BAB 3 (`Diagram Blok Draw.io`)** | **BAB 3 (`Gambar Kutipan, Persamaan & Tabel`)** |
| ![Diagram Blok](previews/preview-bab3-diagram-persamaan.png) | ![Tabel dan Persamaan](previews/preview-bab3-tabel.png) |

---

## Fitur Utama

- **Format A4 satu sisi** dengan margin simetris `25,4 mm`, font `Times New Roman 12 pt`, spasi rapi, dan indentasi awal paragraf `10 mm`.
- **Halaman sampul bersih** dengan logo PENS *grayscale* di kiri atas, label `PROGRES / PROYEK AKHIR` rata kanan atas, tanpa nomor halaman; isi langsung dimulai dari **BAB 1 (halaman 1)**.
- **Heading bertingkat otomatis**: `BAB N` terpusat tebal, `1.1 JUDUL` huruf kapital tebal, `1.1.1 Judul` *Title Case* tebal, serta sub-bagian level-4 **tanpa nomor** tebal *Title Case*.
- **Helper siap pakai** di `template.typ`:
  - `fig-progress`: gambar rata tengah dengan keterangan `Sumber : ...` (`10 pt` reguler) tepat di bawah gambar dan di atas *caption* miring `10 pt`.
  - `table-progress`: *caption* miring `10 pt` di atas tabel, garis penuh `0,5 pt`, baris header tebal rata tengah berlatar abu-abu muda (`#D9D9D9`), dan `Sumber : ...` di bawah tabel.
  - Persamaan matematis (`#figure(..., kind: "equation")`): rata kiri menjorok **`10 mm`** dengan label tebal rata kanan **`(Persamaan X.Y)`**.
  - `subfig`: susunan subgambar `(a)`, `(b)` rapi.
  - `quote-short` dan `quote-long`: kutipan langsung pendek (miring dalam tanda petik) dan kutipan langsung panjang (`>2` baris, font `10 pt`, menjorok kiri-kanan `10 mm`).
  - `appendix-cover`: halaman pemisah judul lampiran berbingkai di tengah halaman.
- **Daftar Pustaka otomatis** gaya **IEEE** dari `references.bib`.
- **Contoh diagram vektor editable**: `figures/contoh-diagram-sistem.drawio` (+ `.drawio.pdf`) dan `figures/contoh-arsitektur-kutipan.svg`.

---

## Struktur Direktori

```text
pens-progress-report-typst/
├── assets/
│   ├── pens_logo_gray.jpg        # Logo PENS grayscale (bawaan sampul progres)
│   └── pens_logo.jpg             # Logo PENS berwarna (opsional)
├── chapters/
│   ├── bab1_pendahuluan.typ      # 1.1–1.5 + opsi Batasan Masalah & Sistematika Penulisan
│   ├── bab2_kajian_pustaka.typ   # 2.1–2.3 + contoh sitasi, kutipan pendek/panjang & parafrase
│   ├── bab3_desain_sistem.typ    # 3.1–3.2 + contoh diagram, persamaan, dan tabel
│   ├── bab4_eksperimen_dan_analisis.typ
│   ├── bab5_penutup.typ
│   └── lampiran.typ              # Halaman Lampiran + kartu judul berbingkai
├── figures/
│   ├── contoh-diagram-sistem.drawio
│   ├── contoh-diagram-sistem.drawio.pdf
│   └── contoh-arsitektur-kutipan.svg
├── previews/                     # Gambar pratinjau untuk dokumentasi
├── main.typ                      # Berkas utama (isi identitas & daftar bab)
├── template.typ                  # Definisi tata letak dan fungsi helper
├── lib.typ                       # Entry point paket Typst
├── typst.toml                    # Metadata paket Typst
├── references.bib                # Contoh daftar pustaka BibTeX (IEEE)
└── LICENSE
```

---

## Instalasi & Cara Penggunaan

### 1. Pasang Typst CLI

- **Windows (PowerShell)**:
  ```powershell
  winget install --id Typst.Typst
  ```
- **macOS (Homebrew)**:
  ```bash
  brew install typst
  ```
- **Linux**:
  Unduh biner resmi dari [halaman rilis Typst](https://github.com/typst/typst/releases) atau pasang lewat `cargo install --locked typst-cli`.

Pastikan font **Times New Roman** tersedia di komputer (bawaan Windows dan macOS; pada Linux bisa memasang paket `ttf-mscorefonts-installer` atau mengganti `body-font` di `template.typ` ke font serif metrik setara seperti `Liberation Serif`).

> **Tip:** Pasang ekstensi **Tinymist Typst** di VS Code untuk pratinjau PDF secara langsung (*live preview*) dan pelengkapan otomatis sitasi `@kunci`.

### 2. Clone Repositori & Isi Identitas

```bash
git clone https://github.com/aryqnugroho/pens-progress-report-typst.git
cd pens-progress-report-typst
```

Buka `main.typ` lalu ubah blok identitas Anda:

```typ
#show: progress-report.with(
  title: [JUDUL PROYEK AKHIR ANDA],
  document-title: "Progres Proyek Akhir - Judul Anda",
  author: "Nama Lengkap Mahasiswa",
  student-id-label: "NRP.",
  student-id: "1234567890",
  advisors: (
    (name: "Nama Pembimbing 1, Gelar", id: "NIP. 19xxxxxxxxxxxxxx"),
    (name: "Nama Pembimbing 2, Gelar", id: "NIP. 19xxxxxxxxxxxxxx"),
  ),
  study-program: [PROGRAM STUDI SARJANA TERAPAN \ TEKNIK TELEKOMUNIKASI],
  department: "DEPARTEMEN TEKNIK ELEKTRO",
  institution: "POLITEKNIK ELEKTRONIKA NEGERI SURABAYA",
  year: "2026",
  logo: "assets/pens_logo_gray.jpg", // ganti ke "assets/pens_logo.jpg" jika perlu berwarna
)
```

### 3. Kompilasi ke PDF

```bash
# Kompilasi satu kali
typst compile main.typ main.pdf

# Mode pantau otomatis setiap kali berkas disimpan
typst watch main.typ main.pdf
```

---

## Ringkasan Penggunaan Helper

### Gambar & Keterangan Sumber

```typ
// Gambar buatan sendiri
#fig-progress(
  image("../figures/contoh-diagram-sistem.drawio.pdf", width: 98%),
  [Diagram blok sistem yang diusulkan],
) <fig:diagram-sistem>

// Gambar kutipan (menampilkan "Sumber : ..." tepat di atas caption)
#fig-progress(
  image("../figures/contoh-arsitektur-kutipan.svg", width: 92%),
  [Arsitektur pemantauan tiga lapis],
  source: [Pratama & Wulandari @pratama2024],
) <fig:arsitektur-kutipan>
```

Rujuk di dalam paragraf dengan `@fig:diagram-sistem` (otomatis tercetak **Gambar 3.1**).

### Subgambar `(a)` dan `(b)`

```typ
#fig-progress(
  [
    #subfig(image("../figures/panel-a.png", width: 80%), "a", [Deskripsi panel pertama])
    #v(0.5em)
    #subfig(image("../figures/panel-b.png", width: 80%), "b", [Deskripsi panel kedua])
  ],
  [Perbandingan dua hasil pengukuran],
) <fig:perbandingan>
```

### Tabel (Header Abu-Abu `#D9D9D9` & Sumber di Bawah)

```typ
#table-progress(
  [Spesifikasi parameter sistem],
  columns: (28%, 36%, 36%),
  size: 9.5pt,
  header: ([Parameter], [Spesifikasi / Nilai], [Keterangan]),
  source: [Badan Pusat Statistik @bps2024], // hapus baris ini jika tabel olahan sendiri
  [Format Data], [JSON (RFC 8259)], [Struktur muatan pertukaran],
  [Laju Pengiriman], [1 Hz], [Interval perekaman data uji],
) <tab:spesifikasi>
```

Rujuk dengan `@tab:spesifikasi` (**Tabel 3.1**). Jaga agar setiap tabel tetap muat dalam **1 halaman**.

### Persamaan Matematis (Indentasi Kiri `10 mm`, Label Tebal Kanan)

```typ
#figure(
  $ y_"norm" = (x - x_min) / (x_max - x_min) $,
  kind: "equation",
  supplement: [Persamaan],
) <eq:normalisasi>
```

Rujuk dengan `@eq:normalisasi` (**Persamaan 3.1**).

### Kutipan & Daftar Pustaka (IEEE)

```typ
// Parafrase
Hasil pengukuran sebelumnya menunjukkan penurunan rugi lintasan @pratama2024.

// Kutipan langsung pendek (1–2 baris)
#quote-short([pembingkaian ringkas menekan beban kanal serial], [@rahmawati2023 @ietf2017json])

// Kutipan langsung panjang (>2 baris, 10 pt, menjorok kiri-kanan 10 mm)
#quote-long([Isi kutipan langsung yang panjang dari buku atau makalah acuan...], [@pressman2020])
```

### Lampiran

```typ
#appendix-cover[Lampiran A: Skema Rangkaian]
```

---

## Panduan Kolaborasi dengan AI Agent (Standar Akademik, Anti-AI-Slop)

Jika Anda mengerjakan laporan bersama AI Agent (Antigravity, Claude Code, Codex, Cursor, dan sejenisnya), kombinasi tiga alat berikut membantu menjaga kualitas bahasa, keakuratan sitasi, dan kerapian diagram agar tetap terbaca seperti tulisan akademik manusia.

### 1. Skill Bahasa Indonesia Akademik: `humanizer-indonesia`

[`humanizer-indonesia`](https://github.com/adhiprib/humanizer-indonesia.git) adalah skill khusus untuk menyunting teks bahasa Indonesia agar tidak kaku, tidak terasa seperti terjemahan mesin (*kalke*), dan tetap mengikuti kaidah EYD V serta KBBI tanpa mengubah angka, hasil eksperimen, atau sitasi.

**Instalasi cepat:**

```bash
# Untuk Antigravity (global skills)
git clone https://github.com/adhiprib/humanizer-indonesia.git ~/.gemini/config/skills/humanizer-indonesia

# Atau per-proyek (bisa dibaca berbagai AI coding agent)
git clone https://github.com/adhiprib/humanizer-indonesia.git .agents/skills/humanizer-indonesia
```

*(Di Windows PowerShell, ganti `~` dengan `$HOME`.)*

**Cara pakai:**

- Minta AI Agent memakai `/humanizer-id` atau instruksikan: *"rapikan bahasa Bab 1–3 dengan humanizer-indonesia preset akademik tanpa mengubah angka, fakta, dan sitasi."*
- Untuk audit metrik gaya secara kuantitatif pada berkas bab:
  ```bash
  python ~/.gemini/config/skills/humanizer-indonesia/scripts/metrik.py --preset akademik chapters/bab1_pendahuluan.typ
  ```
- **Hal yang dijaga**: memakai *jika* (bukan *bila*), menghindari *di mana*/*yang mana* sebagai terjemahan *where*/*which*, membatasi daftar triplet seragam, menghilangkan kalimat pembuka klise AI, serta selalu menjaga keutuhan sitasi `@kunci` dan nilai pengukuran.

### 2. Pembuatan Diagram Profesional (Anti-AI-Slop)

Hindari menghasilkan diagram laporan dengan *image generator* generatif (teks sering salah eja, tidak presisi, dan terlihat seperti *AI slop*). Gunakan kombinasi dua pendekatan berikut:

#### a. Rekomendasi Utama — Draw.io (MCP / Desktop CLI)

Gunakan **Draw.io** (`diagrams.net`) untuk **diagram blok sistem, arsitektur jaringan, *flowchart*, dan struktur paket data** yang masuk ke dalam PDF laporan:

- Berbasis XML terbuka (`.drawio`) sehingga setiap kotak, garis, dan label mudah Anda sunting ulang saat revisi dosen.
- Mendukung ekspor **vektor PDF/SVG tajam** yang tetap jernih saat diperbesar di Typst (`image("../figures/nama.drawio.pdf")`).
- Gaya akademik bersih: perutean garis ortogonal lurus (`edgeStyle=orthogonalEdgeStyle;rounded=0`), palet warna terbatas (netral slate, biru tua, dan satu aksen hangat), tanpa bayangan neon, gradien berlebihan, atau emoji.

Jika memasang Draw.io Desktop, AI Agent dapat mengekspor berkas `.drawio` langsung lewat CLI:

```powershell
# Windows PowerShell
& "C:\Program Files\draw.io\draw.io.exe" --disable-gpu -x -f pdf --crop -e -b 10 `
  -o figures/contoh-diagram-sistem.drawio.pdf `
  figures/contoh-diagram-sistem.drawio
```

Lihat contoh siap pakai pada [`figures/contoh-diagram-sistem.drawio`](figures/contoh-diagram-sistem.drawio).

#### b. Rekomendasi Pendamping — Notion MCP

Manfaatkan **Notion MCP** yang terhubung ke AI Agent untuk mempermudah tahap perancangan dan dokumentasi sebelum naskah dipindahkan ke Typst:

- Menyimpan **bank catatan riset, ringkasan jurnal, dan matriks perbandingan penelitian terkait** dalam satu *workspace* terstruktur.
- Menyusun *outline* Bab 1–5 secara kolaboratif bersama pembimbing atau rekan tim.
- Membuat **draf cepat diagram arsitektur/alur berbasis Mermaid** langsung di halaman Notion menggunakan AI Agent untuk menyepakati alur logika terlebih dahulu, lalu mematangkannya menjadi diagram vektor presisi di Draw.io (`.drawio.pdf`) untuk dicetak di laporan.

### 3. Contoh Prompt Siap Pakai untuk AI Agent

**Menyusun & merapikan bab dengan `humanizer-indonesia`:**
```text
Tolong rapikan bahasa pada chapters/bab1_pendahuluan.typ menggunakan skill
humanizer-indonesia (preset akademik). Jangan mengubah angka, istilah teknis,
rujukan @kunci, maupun sintaks Typst (#fig-progress, #table-progress).
Setelah selesai, jalankan typst compile main.typ dan pastikan 0 peringatan.
```

**Membuat diagram blok vektor standar akademik (Draw.io):**
```text
Buatkan diagram blok sistem 3 bagian di figures/blok-sistem.drawio bergaya
diagram teknik akademik (palet navy-slate netral, garis ortogonal lurus,
tanpa emoji/glow/rounded berlebih). Gunakan figures/contoh-diagram-sistem.drawio
sebagai acuan gaya, ekspor ke PDF vektor ter-crop, lalu sematkan ke
chapters/bab3_desain_sistem.typ dengan #fig-progress.
```

**Menarik catatan & draf diagram dari Notion MCP ke Typst:**
```text
Baca halaman outline Proyek Akhir dan tabel perbandingan jurnal saya di Notion
melalui Notion MCP. Susun draf kerangka Bab 2 (Penelitian Terkait) ke format
chapters/bab2_kajian_pustaka.typ beserta tabel #table-progress, lalu buat
draf awal diagram alur Mermaid di Notion agar bisa saya tinjau sebelum
dikonversi ke Draw.io.
```

---

## Kredit & Lisensi

- Struktur dasar proyek Typst untuk lingkungan PENS terinspirasi dari [`azzamjhd/community-pens-report`](https://github.com/azzamjhd/community-pens-report).
- Kode template dilisensikan di bawah **MIT License** — lihat berkas [`LICENSE`](LICENSE).
- Aset logo PENS (`assets/pens_logo_gray.jpg` dan `assets/pens_logo.jpg`) merupakan milik **Politeknik Elektronika Negeri Surabaya** dan disertakan hanya untuk kebutuhan penyusunan laporan akademik di lingkungan PENS (tidak tercakup dalam lisensi MIT).
