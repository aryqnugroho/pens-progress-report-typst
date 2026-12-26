#import "template.typ": *

// =============================================================
//  Template Laporan Progres Proyek Akhir PENS (A4, satu sisi)
//  Isi identitas Anda di dalam blok `progress-report.with(...)`.
// =============================================================

#show: progress-report.with(
  title: [JUDUL PROYEK AKHIR],
  document-title: "Progres Proyek Akhir - Judul Proyek Akhir",
  author: "Nama Mahasiswa",
  student-id-label: "NRP.",
  student-id: "0000000000",
  advisors: (
    (name: "Nama Pembimbing 1, Gelar", id: "NIP. 000000000000000000"),
    (name: "Nama Pembimbing 2, Gelar", id: "NIP. 000000000000000000"),
  ),
  study-program: [PROGRAM STUDI SARJANA TERAPAN \ [NAMA PRODI]],
  department: "[NAMA DEPARTEMEN]",
  institution: "POLITEKNIK ELEKTRONIKA NEGERI SURABAYA",
  year: "2026",
  // Gunakan logo bawaan PENS grayscale; ganti ke "assets/pens_logo.jpg" jika perlu berwarna
  logo: "assets/pens_logo_gray.jpg",
)

// Isi laporan (Sampul -> BAB 1 halaman 1 -> ... -> DAFTAR PUSTAKA -> LAMPIRAN)
#include "chapters/bab1_pendahuluan.typ"
#include "chapters/bab2_kajian_pustaka.typ"
#include "chapters/bab3_desain_sistem.typ"
#include "chapters/bab4_eksperimen_dan_analisis.typ"
#include "chapters/bab5_penutup.typ"

// Daftar Pustaka otomatis dari references.bib (gaya IEEE)
#heading(level: 1, numbering: none)[DAFTAR PUSTAKA]
#bibliography("references.bib", title: none, style: "ieee")

// Lampiran (hapus atau beri komentar jika laporan progres belum memuat lampiran)
#include "chapters/lampiran.typ"
