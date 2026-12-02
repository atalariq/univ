#set terms(hanging-indent: 1.5em)

#set table(
  inset: 6pt,
  stroke: none
)

#let horizontalRule = line(start: (25%,0%), end: (75%,0%))
// Polyfill divider to allow compiling with typst < 0.15:
#let divider = if "divider" in std { divider } else { horizontalRule }

#show figure.where(
  kind: table
): set figure.caption(position: top)

#show figure.where(
  kind: image
): set figure.caption(position: bottom)

#let content-to-string(content) = {
  if content.has("text") {
    content.text
  } else if content.has("children") {
    content.children.map(content-to-string).join("")
  } else if content.has("body") {
    content-to-string(content.body)
  } else if content == [ ] {
    " "
  }
}
#let conf(
  title: none,
  subtitle: none,
  authors: (),
  keywords: (),
  date: none,
  abstract-title: none,
  abstract: none,
  thanks: none,
  cols: 1,
  margin: (x: 1.25in, y: 1.25in),
  paper: "us-letter",
  lang: "en",
  region: "US",
  font: none,
  fontsize: 11pt,
  mathfont: none,
  codefont: none,
  linestretch: 1,
  sectionnumbering: none,
  linkcolor: none,
  citecolor: none,
  filecolor: none,
  pagenumbering: "1",
  doc,
) = {
  set document(
    title: title,
    keywords: keywords,
  )
  set document(
      author: authors.map(author => content-to-string(author.name)).join(", ", last: " & "),
  ) if authors != none and authors != ()
  set page(
    paper: paper,
    margin: margin,
    numbering: pagenumbering,
    columns: cols
  )

  set par(
    justify: true,
    leading: linestretch * 0.65em
  )
  set text(lang: lang,
           region: region,
           size: fontsize)

  set text(font: font) if font != none
  show math.equation: set text(font: mathfont) if mathfont != none
  show raw: set text(font: codefont) if codefont != none

  set heading(numbering: sectionnumbering)

  show link: set text(fill: rgb(content-to-string(linkcolor))) if linkcolor != none
  show ref: set text(fill: rgb(content-to-string(citecolor))) if citecolor != none
  show link: this => {
    if filecolor != none and type(this.dest) == label {
      text(this, fill: rgb(content-to-string(filecolor)))
    } else {
      text(this)
    }
  }

  if title != none {
    place(top, float: true, scope: "parent", clearance: 4mm, block(below: 1em, width: 100%)[
      #if title != none {
        align(center, block[
            #text(weight: "bold", size: 1.5em, hyphenate: false)[#title #if thanks != none {
                footnote(thanks, numbering: "*")
                counter(footnote).update(n => n - 1)
              }]
            #(
              if subtitle != none {
                parbreak()
                text(weight: "bold", size: 1.25em, hyphenate: false)[#subtitle]
              }
             )])
      }

      #if authors != none and authors != [] {
        let count = authors.len()
        let ncols = calc.min(count, 3)
        grid(
          columns: (1fr,) * ncols,
          row-gutter: 1.5em,
          ..authors.map(author => align(center)[
            #author.name \
            #author.affiliation \
            #author.email
          ])
        )
      }

      #if date != none {
        align(center)[#block(inset: 1em)[
            #date
          ]]
      }

      #if abstract != none {
        block(inset: 2em)[
          #text(weight: "semibold")[#abstract-title] #h(1em) #abstract
        ]
      }
    ])
  }
  doc
}
#show: doc => conf(
  title: [Ringkasan Cepat PPWL],
  subtitle: [Peta konsep P4--P14 untuk review dan tanya-jawab],
  authors: (
    ( name: [Atalariq Barra Hadinugraha],
      affiliation: "",
      email: "" ),
    ),
  date: [3 Desember 2026],
  lang: "id",
  abstract-title: [Ringkasan],
  margin: (x: 2cm,y: 2cm,),
  fontsize: 10pt,
  pagenumbering: "1",
  cols: 1,
  doc,
)

#set par(spacing: 1em)
#set text(size: 10.5pt)

= Cara memakai ringkasan ini
<cara-memakai-ringkasan-ini>
Setiap jawaban dibuat untuk pertanyaan asprak: definisi singkat, masalah
yang diselesaikan, kapan dipakai, dan cara pakai. Kalau diminta
menjelaskan, jawab dengan urutan #strong[apa → kenapa → kapan →
bagaimana → trade-off]. Jangan hanya menyebut nama method.

= Dasar HTTP dan Laravel
<dasar-http-dan-laravel>
#strong[Q: Apa yang terjadi saat request masuk ke Laravel?] A: Request
masuk lewat `public/index.php`, diteruskan ke HTTP kernel, melewati
middleware, dicocokkan ke route, dijalankan controller, lalu response
dikirim. Tujuannya supaya setiap request punya alur yang bisa dilacak
saat debugging.

#strong[Q: Kenapa memakai routing, bukan file PHP terpisah?] A: Routing
memusatkan pemetaan URL ke handler, memberi nama route, dan memudahkan
middleware. Tanpa routing, URL tersebar dan sulit diubah.

#strong[Q: Apa peran controller?] A: Menerima request, memanggil
model/service, lalu mengembalikan view, redirect, atau JSON. Controller
menjaga logika request tetap terpisah dari template.

#strong[Q: Kenapa ada middleware?] A: Middleware memeriksa request
sebelum/sesudah controller, misalnya `auth`, `admin`, atau `throttle`.
Tanpa middleware, pemeriksaan yang sama ditulis ulang di setiap route.

#strong[Q: Kenapa memakai Blade dan komponen?] A: Blade menyediakan
layout, directive, escaping otomatis, dan komponen yang bisa dipakai
ulang. Tanpa itu, HTML dan logika tampilan diduplikasi di banyak
halaman.

#strong[Q: Kenapa form butuh CSRF, session, dan flash?] A: CSRF mencegah
form palsu, session menyimpan state login, dan flash membawa pesan satu
kali setelah redirect. Ketiganya melindungi alur POST/redirect.

#strong[Q: Kenapa validasi harus di server?] A: Validasi HTML hanya
untuk UX dan bisa dilewati. Validasi server memastikan data yang masuk
ke database benar, aman, dan sesuai aturan.

= Data dan Eloquent
<data-dan-eloquent>
#strong[Q: Kenapa memakai migration?] A: Migration mencatat perubahan
skema sebagai kode yang bisa dijalankan dan dibatalkan. Tim lain dan
server mendapat skema yang sama tanpa SQL manual.

#strong[Q: Kenapa memakai Eloquent, bukan query SQL biasa?] A: Eloquent
memetakan baris ke objek, menangani relasi, casting, dan binding
parameter. Query SQL tetap bisa dipakai untuk kasus yang butuh kontrol
penuh.

#strong[Q: Kenapa mass assignment perlu dilindungi?] A: `create()` dan
`update()` menerima array dari request. Tanpa `$fillable` atau
`$guarded`, pengguna bisa mengisi kolom yang tidak boleh diubah.

#strong[Q: Kapan memakai relasi?] A: Saat data saling terkait: proyek
punya kategori, gambar, dan teknologi. Relasi menggantikan join manual
dan menjaga data tetap konsisten.

#strong[Q: Apa itu N+1 dan bagaimana menghindarinya?] A: N+1 terjadi
saat satu query utama diikuti satu query per baris untuk relasi.
Solusinya eager loading `with(['category', 'technologies'])` atau
`withCount()`.

#strong[Q: Kenapa memakai query scope?] A: Scope membungkus kondisi yang
sering dipakai, seperti `published()` atau `sorted()`. Kondisi tidak
ditulis ulang dan mudah diuji.

#strong[Q: Kenapa data daftar perlu pagination?] A: Tanpa pagination,
semua baris dimuat sekaligus dan halaman menjadi berat. `paginate()`
memecah hasil dan `withQueryString()` menjaga filter di URL.

#strong[Q: Apa bedanya seeder dan factory?] A: Seeder mengisi data awal
aplikasi; factory membuat data untuk satu test. Seeder untuk demo/setup,
factory untuk isolasi test.

= Autentikasi dan keamanan
<autentikasi-dan-keamanan>
#strong[Q: Apa bedanya authentication dan authorization?] A:
Authentication membuktikan siapa pengguna; authorization menentukan apa
yang boleh ia lakukan. Login bukan berarti boleh mengubah semua data.

#strong[Q: Kenapa perlu RBAC?] A: Role dan middleware mencegah user
biasa membuka area admin. Pemeriksaan dipusatkan, bukan di setiap tombol
atau method.

#strong[Q: Kenapa password harus di-hash?] A: Hash satu arah membuat
password tidak bisa dibaca langsung saat database bocor. Verifikasi
memakai `Hash::check()`, bukan menyimpan plain text.

#strong[Q: Bagaimana upload file yang aman?] A: Validasi tipe, ukuran,
dan dimensi; simpan di disk dengan nama unik; hapus file lama saat
diganti. Jangan percaya nama file dari pengguna.

#strong[Q: Kenapa form dan API perlu rate limit?] A: Rate limit mencegah
bot membanjiri form atau endpoint. Batas per IP dalam jendela waktu
memberi respons 429, bukan membebani server.

= Pencarian, API, dan rate limit
<pencarian-api-dan-rate-limit>
#strong[Q: Kenapa search, filter, dan sorting dipisah?] A: Ketiganya
menjawab kebutuhan berbeda: menemukan, menyaring, dan mengurutkan.
Menggabungkannya membuat query sulit dibaca dan diuji.

#strong[Q: Apa itu REST API?] A: Gaya arsitektur yang memakai resource,
URL, dan method HTTP. Server tidak menyimpan state percakapan; setiap
request membawa informasi yang dibutuhkan.

#strong[Q: Kenapa memakai API Resource?] A: Resource mengubah model
menjadi bentuk JSON yang stabil. Field database tidak bocor dan
perubahan internal tidak langsung memutus klien.

#strong[Q: Kenapa status code penting?] A: Klien perlu membedakan
sukses, validasi gagal, tidak ditemukan, dan rate limit. 200, 201, 404,
422, dan 429 memberi arti yang berbeda.

= Cache dan queue
<cache-dan-queue>
#strong[Q: Apa itu cache-aside?] A: Aplikasi membaca cache dulu; jika
kosong, query database lalu simpan hasilnya. Cocok untuk data yang
sering dibaca, jarang berubah, dan sama untuk semua orang.

#strong[Q: TTL atau invalidation?] A: TTL adalah jaring pengaman;
invalidation adalah mekanisme utama. Tanpa `forget()` setelah write,
data lama tetap tampil sampai TTL habis.

#strong[Q: Kenapa cache harus diukur?] A: Cache bisa menambah query jika
driver database. Ukur query total dan query domain sebelum/sesudah,
bukan hanya merasa lebih cepat.

#strong[Q: Kenapa notifikasi dipindah ke queue?] A: Pekerjaan lambat
tidak boleh menahan response. Request menyimpan pesan dan mengirim job;
worker mengerjakannya di proses terpisah.

#strong[Q: Bagaimana failed job ditangani?] A: Job yang melewati
`$tries` masuk `failed_jobs`\; `failed()` menulis log. Setelah
diperbaiki, `queue:retry all` mengembalikan job ke antrean.

#strong[Q: Apa itu idempotency?] A: Pekerjaan yang diulang tidak
menghasilkan efek ganda. Untuk notifikasi, periksa ID/status sebelum
mengirim, jangan mengandalkan retry untuk efek samping.

= Testing dan deployment
<testing-dan-deployment>
#strong[Q: Kenapa feature test, bukan hanya cek manual?] A: Feature test
mengirim request HTTP dan memeriksa response/database. Cek manual tidak
konsisten dan tidak menangkap regresi di middleware atau validasi.

#strong[Q: Kenapa test memakai database dan cache terpisah?] A:
`phpunit.xml` memakai SQLite in-memory, cache array, dan queue sync.
Test tidak mengotori database pengembangan dan setiap test mulai bersih.

#strong[Q: Apa bedanya image, container, dan volume?] A: Image adalah
paket; container adalah image yang berjalan; volume adalah data yang
bertahan saat container dihapus. Database dan upload butuh volume.

#strong[Q: Kenapa Dockerfile multi-stage?] A: Tahap `vendor` dan
`assets` membangun dependensi; tahap `runtime` hanya membawa hasilnya.
Node dan Composer tidak ikut ke image akhir.

#strong[Q: Kenapa memakai Docker Compose?] A: Compose menjalankan app,
queue, dan db dengan network dan konfigurasi yang sama. Service saling
memanggil lewat nama, misalnya host `db`.

#strong[Q: Apa yang wajib di production?] A: `APP_DEBUG=false`, document
root `public/`, aset sudah dibuild, config/route/ view di-cache,
migration dijalankan, dan queue worker hidup.

#strong[Q: Bagaimana rollback deployment?] A: Simpan image sebelumnya,
siapkan rollback migration, dan verifikasi healthcheck. Deploy tanpa
rencana rollback memperpanjang downtime.

= Frontend dan aset
<frontend-dan-aset>
#strong[Q: Kenapa memakai Tailwind dan komponen Blade?] A: Utility CSS
dan komponen mengurangi CSS/markup duplikat. Token dan komponen membuat
tampilan konsisten di halaman publik dan admin.

#strong[Q: Kenapa layout harus responsif?] A: Tabel, form, dan navigasi
harus tetap bisa dipakai di ponsel. Grid, wrapper `overflow-x-auto`, dan
`container-page` mencegah layout rusak.

#strong[Q: Kenapa dialog harus aksesibel?] A: Dialog perlu nama,
deskripsi, fokus yang terkelola, dan tombol yang jelas. Tanpa itu,
screen reader dan keyboard tidak bisa memakainya.

#strong[Q: Kenapa memakai Vite?] A: Vite membangun CSS/JS, menyediakan
HMR saat development, dan menghasilkan manifest dengan cache busting
untuk production.

= Cara menjawab pertanyaan asprak
<cara-menjawab-pertanyaan-asprak>
#strong[Q: Kalau ditanya “kenapa”, bagaimana menjawabnya?] A: Mulai dari
masalah yang diselesaikan, lalu pilihan yang dipakai, lalu
trade-off-nya. Contoh: “Cache dipakai karena query yang sama diulang;
TTL menjaga data basi, tetapi invalidation tetap perlu setelah write.”

#strong[Q: Kalau tidak tahu jawabannya?] A: Sebutkan yang diketahui,
batasannya, dan cara mencarinya di dokumentasi. Jangan mengarang nama
method atau perilaku framework.
