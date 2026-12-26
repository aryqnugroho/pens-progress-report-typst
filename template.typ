// =============================================================
//  Template Laporan Progres Proyek Akhir PENS (A4, satu sisi)
//  Repositori: https://github.com/aryqnugroho/pens-progress-report-typst
// =============================================================

#let body-font = "Times New Roman"
#let mono-font = ("Consolas", "Courier New")

// Subgambar (a), (b), ...
#let subfig(body, label-letter, subcap) = block(width: 100%, {
  set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
  align(center, body)
  v(0.2em)
  align(center, text(size: 10pt)[(#label-letter) #subcap])
})

// Gambar standar template progres PENS:
// `Sumber : ...` (10 pt reguler, rata tengah) tepat di bawah gambar & di atas caption italic 10 pt
#let fig-progress(img, caption, source: none) = figure(
  kind: image,
  supplement: [Gambar],
  caption: caption,
  {
    align(center, img)
    if source != none {
      v(0.3em)
      align(center, text(size: 10pt, style: "normal")[Sumber : #source])
    }
  },
)

// Tabel standar template progres PENS:
// Caption italic 10 pt DI ATAS tabel, border penuh, header tebal rata tengah abu-abu #D9D9D9,
// dan `Sumber : ...` (10 pt reguler, rata tengah) DI BAWAH tabel jika tabel merupakan kutipan.
#let table-progress(
  caption,
  columns: auto,
  size: 9.5pt,
  inset: 4.5pt,
  col-align: none,
  header: (),
  source: none,
  ..cells,
) = figure(
  kind: table,
  supplement: [Tabel],
  caption: caption,
  {
    set text(size: size)
    show table.cell: set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    table(
      columns: columns,
      stroke: 0.5pt + black,
      inset: inset,
      fill: (_, row) => if row == 0 { rgb("#D9D9D9") } else { none },
      align: (col, row) => {
        if row == 0 {
          center + horizon
        } else if col-align != none {
          col-align.at(col, default: left + top)
        } else {
          left + top
        }
      },
      table.header(
        repeat: true,
        ..header.map(h => strong(h)),
      ),
      ..cells,
    )
    if source != none {
      v(0.3em)
      align(center, text(size: 10pt, style: "normal")[Sumber : #source])
    }
  },
)

// Kutipan langsung pendek (1–2 baris): tanda petik ganda, miring, diikuti sitasi
#let quote-short(body, cite-ref) = [“#emph(body)” #cite-ref]

// Kutipan langsung panjang (>2 baris): paragraf terpisah, 10 pt, menjorok kiri-kanan 10 mm
#let quote-long(body, cite-ref) = block(
  width: 100%,
  inset: (x: 10mm),
  above: 0.65em,
  below: 0.65em,
  {
    set text(size: 10pt)
    set par(first-line-indent: 0pt, justify: true, leading: 0.58em)
    [“#body” #cite-ref]
  },
)

// Halaman pemisah judul lampiran berbingkai di tengah halaman
#let appendix-cover(title) = {
  pagebreak()
  align(center + horizon, box(
    stroke: 0.8pt + black,
    inset: (x: 24pt, y: 12pt),
    text(size: 14pt, weight: "regular")[#title],
  ))
}

// Halaman sampul PROGRES PROYEK AKHIR (A4 putih bersih, tanpa nomor halaman)
#let progress-cover(
  logo,
  title,
  author,
  student-id-label,
  student-id,
  advisors,
  study-program,
  department,
  institution,
  year,
) = {
  set page(
    paper: "a4",
    margin: (x: 25.4mm, top: 24mm, bottom: 25.4mm),
    numbering: none,
    header: none,
    footer: none,
  )
  set par(first-line-indent: 0pt, justify: false, leading: 0.55em)

  grid(
    columns: (auto, 1fr),
    align: (left + horizon, right + horizon),
    image(logo, width: 3.1cm),
    pad(top: 4mm, text(weight: "bold", size: 15.5pt)[
      #set par(leading: 0.45em)
      PROGRES \
      PROYEK AKHIR
    ]),
  )

  v(2.6cm)
  align(center, block(width: 94%)[
    #set par(leading: 0.58em)
    #text(weight: "bold", size: 13.5pt)[#upper(title)]
  ])

  v(3.4cm)
  align(center)[
    #text(weight: "bold", size: 12.5pt)[#author] \
    #text(size: 12.5pt)[#student-id-label #student-id]
  ]

  v(1.2cm)
  align(center)[
    #text(weight: "bold", size: 12.5pt)[DOSEN PEMBIMBING]
    #for (i, a) in advisors.enumerate() [
      #if i > 0 { v(0.9em) } else { v(0.35em) }
      #text(size: 12.5pt)[#a.name \ #a.id]
    ]
  ]

  v(1fr)
  align(center)[
    #set par(leading: 0.55em)
    #text(weight: "bold", size: 12.5pt)[
      #upper(study-program) \
      #upper(department) \
      #upper(institution) \
      #year
    ]
  ]
}

// =============================================================
//  Fungsi utama dokumen (`progress-report`)
// =============================================================
#let progress-report(
  title: "JUDUL PROYEK AKHIR",
  document-title: "Progres Proyek Akhir",
  author: "Nama Mahasiswa",
  student-id-label: "NRP.",
  student-id: "0000000000",
  advisors: (
    (name: "Nama Pembimbing 1", id: "NIP. 000000000000000000"),
    (name: "Nama Pembimbing 2", id: "NIP. 000000000000000000"),
  ),
  study-program: [PROGRAM STUDI SARJANA TERAPAN \ [NAMA PRODI]],
  department: "[NAMA DEPARTEMEN]",
  institution: "POLITEKNIK ELEKTRONIKA NEGERI SURABAYA",
  year: "2026",
  logo: "assets/pens_logo_gray.jpg",
  body,
) = {
  set document(title: document-title)

  // Geometri isi: A4 satu sisi, margin seragam 25,4 mm (lebar isi = 159,2 mm)
  set page(
    paper: "a4",
    margin: (x: 25.4mm, top: 25.4mm, bottom: 25.4mm),
    numbering: "1",
    number-align: center,
  )

  set text(font: body-font, size: 12pt, lang: "id")
  set par(
    leading: 0.65em,
    spacing: 0.85em,
    first-line-indent: (amount: 10mm, all: true),
    justify: true,
  )
  show raw: set text(font: mono-font, size: 10pt)
  set enum(indent: 0.4cm, body-indent: 0.45em, spacing: 0.5em)

  // ---------------- Heading ----------------
  // Level 1–3 bernomor; level 4 tidak bernomor (Title Case, bold)
  set heading(numbering: (..nums) => {
    let arr = nums.pos()
    if arr.len() <= 3 {
      arr.map(str).join(".")
    }
  })

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    if it.numbering == none {
      v(0pt)
      align(center, text(weight: "bold", size: 12pt, upper(it.body)))
      v(1.1em)
    } else {
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      counter(figure.where(kind: raw)).update(0)
      counter(figure.where(kind: "equation")).update(0)
      counter(math.equation).update(0)
      v(0pt)
      align(center, block(width: 100%, {
        set par(leading: 0.45em, first-line-indent: 0pt)
        text(weight: "bold", size: 12pt)[BAB #counter(heading).display("1")]
        linebreak()
        text(weight: "bold", size: 12pt, upper(it.body))
      }))
      v(1.1em)
    }
  }

  show heading.where(level: 2): it => {
    let num = counter(heading).display("1.1")
    set par(first-line-indent: 0pt, justify: false)
    block(
      above: 1.35em,
      below: 0.55em,
      sticky: true,
      text(weight: "bold", size: 12pt)[#num #h(0.55em) #upper(it.body)],
    )
  }

  show heading.where(level: 3): it => {
    let num = counter(heading).display("1.1.1")
    set par(first-line-indent: 0pt, justify: false)
    block(
      above: 1.15em,
      below: 0.45em,
      sticky: true,
      text(weight: "bold", size: 12pt)[#num #h(0.45em) #it.body],
    )
  }

  show heading.where(level: 4): it => {
    set par(first-line-indent: 0pt, justify: false)
    block(
      above: 0.95em,
      below: 0.4em,
      sticky: true,
      text(weight: "bold", size: 12pt)[#it.body],
    )
  }

  // ---------------- Gambar, Tabel, & Persamaan ----------------
  set figure(
    numbering: n => {
      let ch = counter(heading).at(here()).at(0)
      [#ch.#n]
    },
    gap: 0.45em,
    placement: none,
  )
  show figure.where(kind: image): set figure(supplement: [Gambar])
  show figure.where(kind: table): set figure(supplement: [Tabel])
  show figure.where(kind: "equation"): set figure(supplement: [Persamaan])

  set math.equation(numbering: none)

  // Caption italic 10 pt, rata tengah
  show figure.caption: it => {
    set text(size: 10pt, style: "italic")
    set par(first-line-indent: 0pt, justify: false, leading: 0.5em)
    align(center, block(width: 100%)[
      #it.supplement #it.counter.display(it.numbering)
      #h(0.35em)
      #it.body
    ])
  }

  // Styling kode inline di dalam sel tabel agar membungkus rapi & seimbang dengan TNR
  show table.cell: cell => {
    show raw.where(block: false): r => {
      let s = r.text.replace("/", "/\u{200b}").replace("_", "_\u{200b}").replace("-", "-\u{200b}")
      box(
        fill: rgb("#f3f4f6"),
        inset: (x: 1.1pt, y: 0pt),
        outset: (y: 1.2pt),
        radius: 1.2pt,
        text(
          font: mono-font,
          size: 0.8em,
          fill: rgb("#1f2937"),
          s,
        ),
      )
    }
    cell
  }

  show figure.where(kind: image): it => {
    v(0.7em)
    block(breakable: false, width: 100%)[
      #align(center, it.body)
      #v(0.25em)
      #it.caption
    ]
    v(0.7em)
  }

  show figure.where(kind: table): it => {
    v(0.7em)
    block(breakable: false, width: 100%)[
      #it.caption
      #v(0.3em)
      #it.body
    ]
    v(0.7em)
  }

  // Persamaan: rata kiri menjorok tepat 10 mm, nomor rata kanan bold `(Persamaan X.Y)`
  show figure.where(kind: "equation"): it => {
    let math-content = if it.body.func() == math.equation {
      math.equation(block: false, math.display(it.body.body))
    } else {
      it.body
    }
    block(breakable: false, width: 100%, above: 1.05em, below: 1.05em, {
      set par(first-line-indent: 0pt, justify: false)
      grid(
        columns: (1fr, auto),
        column-gutter: 1em,
        align: (left + horizon, right + horizon),
        pad(left: 10mm, math-content),
        strong[(Persamaan #it.counter.display(it.numbering))],
      )
    })
  }

  // ---------------- Sampul lalu langsung BAB 1 (halaman 1) ----------------
  progress-cover(
    logo,
    title,
    author,
    student-id-label,
    student-id,
    advisors,
    study-program,
    department,
    institution,
    year,
  )

  pagebreak()
  counter(page).update(1)

  body
}
