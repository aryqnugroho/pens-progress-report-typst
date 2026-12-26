#import "../template.typ": *

= KAJIAN PUSTAKA

Awali bab ini dengan menjelaskan keterkaitan antara permasalahan dan domain kajian pada Proyek Akhir. Setelah itu, sajikan teori penunjang yang mendasari perancangan sistem serta ulasan penelitian terkait untuk memperjelas kebaruan atau posisi pendekatan yang dipilih.

== Deskripsi Permasalahan

Deskripsikan permasalahan teknis secara lebih rinci dibandingkan Bab~1. Penulis dapat menyertakan gambar, tabel, atau skema alur untuk memperjelas titik kendala utama yang harus diatasi pada rancangan Bab~3. Jelaskan batasan metode eksisting, kebutuhan keandalan data, maupun kendala perangkat keras yang ditemui di lapangan.

== Teori Penunjang

Uraikan dasar teori, standar protokol, arsitektur perangkat keras, dan metode evaluasi yang benar-benar dipakai di dalam penelitian. Pastikan setiap definisi teknis, rumus, maupun angka spesifikasi merujuk sumber pustaka yang tepercaya dengan gaya sitasi IEEE seperti @pratama2024.

Untuk menjaga keterbacaan naskah, cantumkan kepanjangan akronim pada kemunculan pertama lalu gunakan singkatan secara konsisten pada paragraf berikutnya. Hindari menyalin teks dari lembar data secara mentah tanpa penjelasan keterkaitannya dengan sistem yang dibangun.

== Penelitian Terkait

Bagian ini membahas karya ilmiah terdahulu yang mengangkat permasalahan serupa tetapi memakai pendekatan, metode, atau arsitektur yang berbeda @santoso2023. Fokuskan ulasan pada perbandingan metode, kelebihan, dan keterbatasan tiap studi agar celah penelitian terlihat jelas @rahmawati2023. Seluruh kutipan wajib mencantumkan sumber pada Daftar Pustaka, baik kutipan langsung maupun tidak langsung.

Untuk kutipan langsung pendek (1--2 baris), gunakan fungsi `quote-short` sehingga teks ditulis miring di dalam tanda petik ganda dan diikuti rujukan pustaka, seperti contoh berikut: #quote-short([pembingkaian paket yang ringkas membantu menekan beban kanal pada tautan serial berkecepatan rendah], [@rahmawati2023 @ietf2017json]).

Adapun untuk kutipan langsung panjang (lebih dari 2 baris), gunakan fungsi `quote-long` agar kutipan tampil pada paragraf terpisah berfont 10~pt dengan margin kiri dan kanan menjorok 10~mm dari batas teks, seperti contoh berikut.

#quote-long([Proses perancangan perangkat lunak dan sistem terintegrasi memerlukan tahapan yang sistematis mulai dari analisis kebutuhan, pemodelan arsitektur, implementasi bertahap, hingga verifikasi kuantitatif terhadap setiap kriteria keberhasilan yang telah ditetapkan sebelumnya.], [@pressman2020])

Untuk kutipan tidak langsung (parafrase), penulis cukup menuliskan rujukan pustaka di akhir kalimat setelah gagasan utama dirumuskan ulang dengan gaya bahasa sendiri @bps2024.
