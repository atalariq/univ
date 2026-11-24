#let kotak(judul) = block(
  width: 100%,
  height: 1.35cm,
  fill: rgb("#eef3fb"),
  stroke: 0.5pt + rgb("#1f3a5f"),
  radius: 3pt,
  inset: 4pt,
  align(center + horizon, text(size: 8.5pt, weight: "bold", judul)),
)

#let panah = align(center + horizon, text(size: 14pt, fill: rgb("#1f3a5f"))[→])

#let alur-uji() = figure(
  kind: image,
  supplement: [Gambar],
  caption: [Layar awal, layar tujuan, dan jalur yang diharapkan pada empat misi.],
  grid(
    columns: (0.45fr, 1.7fr, 0.3fr, 1.7fr, 0.3fr, 1.7fr),
    row-gutter: 4pt,
    align: (center + horizon, center, center, center, center, center),
    [M1], kotak[Beranda], panah, kotak[Katalog], panah, kotak[Detail Produk],
    [M2], kotak[Beranda], panah, kotak[Form Pertanyaan], panah, kotak[Konfirmasi],
    [M3], kotak[Beranda], panah, kotak[Form Testimoni], panah, kotak[Konfirmasi],
    [M4], kotak[Dashboard], panah, kotak[Form Produk], panah, kotak[Daftar Produk],
    [M5], kotak[Portofolio], panah, kotak[Hapus], panah, kotak[Daftar],
  ),
)
