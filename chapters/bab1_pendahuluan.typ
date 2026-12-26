#import "../template.typ": *

= PENDAHULUAN

== Latar Belakang

Uraikan latar belakang permasalahan yang diangkat pada penelitian Proyek Akhir. Bagian ini menjelaskan _problem domain_ yang termuat pada judul beserta alasan mengapa topik tersebut mendesak untuk diselesaikan. Pembahasan akan lebih meyakinkan jika didukung data kuantitatif atau temuan dari sumber resmi maupun literatur terkini @bps2024 @pratama2024.

Sebagai ilustrasi, apabila judul penelitian mengangkat sistem pemantauan lingkungan berdaya rendah untuk wilayah lapangan, latar belakang perlu memaparkan kondisi lapangan, keterbatasan sistem pemantauan yang ada saat ini, serta urgensi pengumpulan data secara andal @pens2025.

== Permasalahan

Jelaskan permasalahan inti yang ingin diselesaikan secara deskriptif dan terukur. Uraian ini menjawab aspek _problem_ pada judul penelitian serta memaparkan faktor teknis yang membuat persoalan tersebut sulit ditangani dengan pendekatan konvensional. Tutup bagian ini dengan rumusan masalah berbentuk daftar bernomor atau paragraf tegas agar batas kajian jelas.

+ Bagaimana merancang arsitektur sistem yang mampu menjawab kendala utama pada skenario penelitian?
+ Bagaimana memastikan keandalan pemrosesan data dan konsistensi keluaran pada kondisi operasional nyata?
+ Bagaimana mengevaluasi kinerja solusi yang diusulkan secara kuantitatif menggunakan metrik yang terukur?

// Opsional: aktifkan subbab berikut jika program studi mewajibkan Batasan Masalah terpisah
// == Batasan Masalah
//
// Sebutkan ruang lingkup perangkat, metode, dataset, dan parameter evaluasi agar pembahasan tetap fokus.

== Tujuan

Rumuskan tujuan penelitian secara singkat, jelas, dan selaras dengan permasalahan di atas. Tujuan sebaiknya menegaskan kontribusi atau pendekatan utama yang ditawarkan dalam menyelesaikan masalah. Misalnya, _“Penelitian Proyek Akhir ini mengajukan suatu metode pemrosesan data terstruktur untuk mengatasi kendala pemantauan lapangan dengan menggabungkan akuisisi terkendali dan evaluasi kinerja kuantitatif.”_

Setelah kalimat pembuka tersebut, jelaskan secara ringkas fitur utama rancangan yang menjadi pembeda dari pendekatan sebelumnya.

== Manfaat

Uraikan manfaat konkret dari hasil Proyek Akhir bagi pihak tertentu, seperti pengguna di lapangan, peneliti lanjutan, atau institusi pendidikan. Hindari klaim yang terlalu umum dan fokus pada dampak teknis yang benar-benar dihasilkan setelah sistem selesai dibangun.

== Sistematika Penulisan

#block(sticky: true)[Sistematika penulisan laporan Progres Proyek Akhir ini disusun dalam lima bab agar alur pembahasan mudah diikuti dari perumusan masalah hingga kesimpulan. Ringkasan isi setiap bab disajikan berikut ini.]

#v(0.35em)
#{
  show table.cell: set par(first-line-indent: 0pt, justify: true, leading: 0.56em)
  table(
    columns: (2.3cm, 1fr),
    stroke: none,
    align: (left + top, left + top),
    inset: (x: 0pt, y: 3.5pt),
    [*Bab 1*], [*Pendahuluan* \
      Memuat latar belakang, permasalahan, tujuan, manfaat, dan sistematika penulisan. Uraian ini menjelaskan konteks serta arah penyelesaian Proyek Akhir.],
    [*Bab 2*], [*Kajian Pustaka* \
      Membahas deskripsi permasalahan secara teknis, teori penunjang yang relevan, serta ulasan penelitian terkait untuk memetakan posisi kontribusi.],
    [*Bab 3*], [*Desain Sistem* \
      Menjelaskan deskripsi solusi, perancangan arsitektur, diagram blok, persamaan matematis, serta rancangan tabel spesifikasi dan skenario pengujian.],
    [*Bab 4*], [*Eksperimen dan Analisis* \
      Memaparkan parameter eksperimen, karakteristik data, lokasi dan waktu pengujian, spesifikasi peralatan, hasil uji, serta analisis terhadap tujuan penelitian.],
    [*Bab 5*], [*Penutup* \
      Merangkum kesimpulan berdasarkan hasil perancangan dan pengujian, disertai saran pengembangan lanjutan terhadap keterbatasan sistem.],
  )
}
