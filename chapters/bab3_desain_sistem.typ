#import "../template.typ": *

= DESAIN SISTEM

Bab ini memaparkan rancangan teknis solusi yang diajukan, mencakup model arsitektur, alur pemrosesan data, persamaan pendukung, spesifikasi komponen, serta rancangan pengujian. Awali pembahasan dengan gambaran umum bagaimana solusi tersebut menjawab permasalahan pada Bab~1.

== Deskripsi Solusi

Jelaskan secara terstruktur fitur-fitur utama yang ditawarkan oleh sistem. Uraikan alasan pemilihan perangkat, metode, maupun protokol komunikasi dibandingkan alternatif lain. Pendekatan yang jelas akan memudahkan penguji memahami keterhubungan antara rumusan masalah, teori pada Bab~2, dan rancangan teknis di bawah ini.

== Perancangan Sistem

Perancangan sistem menguraikan langkah teknis secara menyeluruh mulai dari gambaran tingkat tinggi hingga rincian tiap subsistem. Seluruh gambar diletakkan rata tengah dengan satu baris kosong di atas dan di bawahnya, sedangkan keterangan gambar ditulis miring berukuran 10~pt tepat di bawah gambar. Contoh diagram blok sistem hasil ekspor vektor `.drawio.pdf` ditampilkan pada @fig:diagram-sistem.

#fig-progress(
  image("../figures/contoh-diagram-sistem.drawio.pdf", width: 98%),
  [Contoh diagram blok sistem tiga bagian hasil ekspor vektor Draw.io],
) <fig:diagram-sistem>

Setiap gambar wajib dirujuk dan dibahas di dalam paragraf. @fig:diagram-sistem membagi arsitektur contoh menjadi tiga bagian utama, yaitu Bagian~1 (akuisisi dan pra-pemrosesan), Bagian~2 (modul pemrosesan inti yang menjadi ruang lingkup penelitian), serta Bagian~3 (evaluasi kuantitatif dan penyimpanan keluaran). Jika gambar merupakan kutipan dari sumber lain, tambahkan parameter `source:` pada `fig-progress` agar keterangan `Sumber :` muncul rata tengah berukuran 10~pt di atas caption, sebagaimana dicontohkan pada @fig:arsitektur-kutipan.

#fig-progress(
  image("../figures/contoh-arsitektur-kutipan.svg", width: 92%),
  [Contoh gambar kutipan arsitektur pemantauan tiga lapis],
  source: [Pratama & Wulandari @pratama2024],
) <fig:arsitektur-kutipan>

=== Bagian 1

Jelaskan rincian komponen, antarmuka, dan alur kerja yang termasuk pada Bagian~1. Jika satu bagian memiliki beberapa sub-komponen yang perlu dirinci lebih lanjut, gunakan heading level-4 (empat tanda `=`) agar tampil tebal _Title Case_ tanpa nomor tambahan.

==== Sub-bagian Pemrosesan Utama

Paparkan algoritma atau perhitungan matematis yang mendasari kinerja sistem secara ringkas dan jelas. Persamaan diletakkan menjorok 10~mm dari margin kiri dengan nomor identitas tebal rata kanan. Sebagai contoh, normalisasi nilai sinyal atau skor evaluasi dapat ditulis pada @eq:contoh-norm.

#figure(
  $ y_"norm" = (x - x_min) / (x_max - x_min), quad "dengan " x_max > x_min $,
  kind: "equation",
  supplement: [Persamaan],
) <eq:contoh-norm>

Setiap persamaan wajib dirujuk dan dijelaskan maknanya di dalam teks. @eq:contoh-norm memetakan nilai pengukuran mentah $x$ ke rentang $[0, 1]$ berdasarkan batas minimum $x_min$ dan maksimum $x_max$ selama jendela pengamatan.

Untuk penyajian data terstruktur, gunakan fungsi `table-progress`. Caption tabel ditulis miring 10~pt di atas tabel, baris header diberi latar abu-abu muda (`#D9D9D9`) dengan teks tebal rata tengah, dan keterangan sumber (jika tabel kutipan) diletakkan tepat di bawah tabel seperti pada @tab:contoh-spesifikasi.

#table-progress(
  [Contoh penulisan tabel spesifikasi dengan header abu-abu dan baris sumber],
  columns: (23%, 29%, 48%),
  size: 9.5pt,
  header: ([Parameter], [Spesifikasi / Nilai], [Keterangan]),
  source: [Badan Pusat Statistik @bps2024],
  [Format Data], [JSON (RFC 8259)], [Struktur muatan pertukaran antarsubsistem],
  [Laju Pengiriman], [1 Hz (periodik)], [Interval standar perekaman data uji],
  [Metode Validasi], [Checksum / CRC-32], [Penyaringan data rusak sebelum analisis],
) <tab:contoh-spesifikasi>

Pastikan satu tabel tidak melebihi satu halaman. Jika jumlah baris terlalu panjang, pecah menjadi beberapa tabel terpisah dengan nomor dan judul yang berbeda.

==== Sub-bagian Validasi Data

Uraikan mekanisme pemeriksaan integritas masukan, penanganan nilai hilang, dan pencatatan kesalahan agar hasil pengukuran tetap sah sebelum memasuki tahap evaluasi.

=== Bagian 2

Jelaskan rancangan inti pada Bagian~2, misalnya model klasifikasi, algoritma kendali, protokol komunikasi, atau arsitektur perangkat lunak. Cantumkan diagram alir pendukung jika terdapat percabangan keputusan penting.

==== Modul Konfigurasi Parameter

Dokumentasikan seluruh parameter kerja yang dikunci sebelum eksperimen dilakukan agar pengujian dapat diulang oleh peneliti lain dengan hasil yang konsisten.

=== Bagian 3

Uraikan rancangan evaluasi dan penyajian keluaran pada Bagian~3, termasuk cara menyimpan log mentah, metrik kuantitatif yang dihitung, dan mekanisme visualisasi hasil.

==== Penyimpanan dan Pelaporan Hasil

Jelaskan format arsip (misalnya CSV, JSONL, atau basis data lokal) serta alur pengolahan data menjadi grafik dan tabel analisis untuk dibahas pada Bab~4.
