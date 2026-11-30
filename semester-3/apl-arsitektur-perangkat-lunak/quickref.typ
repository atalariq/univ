#import "@preview/simple-cheatsheet:0.1.0": cheatsheet, container

#show: cheatsheet.with(
  info: (
    title: "APL · INDUSTRY",
    authors: ("Atalariq Barra Hadinugraha",),
  ),
  headers: (align: center, numbering: false),
  layout: (
    font-size: 8pt,
    margin: (x: 9pt, y: 16pt),
    columns: (count: 3, gutter: 6pt),
  ),
)

#set par(leading: 0.62em, spacing: 0.4em, justify: false)
#set list(indent: 0.85em, body-indent: 0.3em, spacing: 0.25em)
#set table(inset: 1.6pt, stroke: 0.25pt + rgb("#b9c3d0"))
#set text(font: ("Liberation Sans", "DejaVu Sans"))

#let warn(body) = block(
  fill: rgb("#fff8e6"),
  stroke: (left: 2pt + rgb("#a66a00")),
  inset: (x: 4pt, y: 3pt),
  radius: 1pt,
  width: 100%,
)[*[!]* #body]

= Pilih gaya arsitektur
#table(
  columns: (1.1fr, 1.35fr),
  [*Sinyal*], [*Pilihan pertama*],
  [Tim kecil, domain belum stabil, transaksi lokal], [Monolith / modular monolith],
  [Perlu batas tegas, belum perlu deploy mandiri], [Modular monolith],
  [Domain perlu deploy terpisah, data masih bisa dikelola], [Service-based],
  [Alasan rilis/scaling/ownership mandiri], [Microservices],
  [Banyak reaksi independen], [EDA broker],
  [Proses bercabang, butuh state/pemulihan], [EDA mediator],
  [Perlu riwayat event], [Stream],
  [Perlu bagi kerja ke worker], [Queue],
)

*Urutan keputusan:*
1. Ukur masalah: rilis, beban, coupling, atau biaya koordinasi?
2. Petakan bounded context dan pemilik data.
3. Pilih unit deploy terkecil yang menyelesaikan masalah.
4. Tentukan jalur gagal dan rollback sebelum memecah.
5. Baru pilih teknologi.

#warn[Microservices bukan default. Kalau masalahnya hanya satu pipeline lambat, perbaiki pipeline dulu.]

= Review arsitektur
*Checklist 60 detik:*
- Unit deploy apa yang benar-benar dirilis bersama?
- Siapa pemilik tiap kelompok data?
- Bagaimana request dari UI ke storage?
- Apa yang terjadi jika satu komponen mati/lambat?
- Apakah dua versi API bisa berjalan bersama?
- Apa trade-off yang diterima?
- Metrik apa yang membuktikan keputusan?
- Di mana rollback dan runbook?

*Red flag:*
#warn[Service banyak tetapi selalu rilis bersamaan -> distributed monolith.]
#warn[Database dipakai bersama tanpa aturan tulis -> coupling tersembunyi.]
#warn[Rantai sinkron panjang -> availability berlipat turun.]
#warn[Entity service per tabel -> chatty, transaksi tersebar.]

= Pecah monolith
*Langkah:*
1. Ukur: build time, deploy frequency, coupling, incident.
2. Petakan bounded context + dependensi.
3. Pilih satu alur bernilai tinggi dengan risiko terkendali.
4. Pisahkan kode, kontrak, dan kepemilikan data.
5. Alihkan traffic bertahap; siapkan rollback.
6. Ukur hasil; lanjut atau berhenti.

*Pola:*
- *Strangler Fig:* rute lama dan baru hidup berdampingan.
- *Atomic decomposition:* ganti fungsi satu service penuh.
- *Stepwise:* pindahkan satu fungsi pada satu waktu.
- *Branch by abstraction:* interface internal untuk rute lama/baru.

*Data migration checklist:*
- Sumber kebenaran per tahap.
- Backfill + verifikasi sebelum switch.
- Dual-write hanya sementara, dengan rekonsiliasi.
- Rollback aman hanya jika data lama bisa membaca perubahan baru.
- Jangan menghapus kolom lama sebelum consumer lama hilang.

= Desain API idempoten
*Untuk operasi dengan efek samping:*
- Terima `Idempotency-Key` dari client.
- Simpan key + hash request + status + response.
- Key sama + body sama -> kembalikan response lama.
- Key sama + body beda -> 409.
- Expiry key sesuai kebutuhan bisnis.

*Error payload:*
```json
{
  "code": "SEAT_TAKEN",
  "message": "Kursi sudah diambil",
  "request_id": "req_123",
  "retryable": false,
  "details": {"seat": "A1"}
}
```

*Status:*
- 400 input salah; 401/403 auth; 404 tidak ada; 409 konflik; 422 validasi; 429 rate limit; 5xx server.
- Jangan mengembalikan 200 untuk kegagalan bisnis.

= Pilih EDA topology
#table(
  columns: (auto, 1fr),
  [Banyak consumer independen], [Broker],
  [Proses panjang/bercabang], [Mediator],
  [Butuh state + recovery], [Mediator],
  [Butuh replay], [Stream],
  [Bagi kerja ke worker], [Queue],
  [Publish setelah commit], [Outbox],
  [Urutan per entity], [Partisi + versi],
  [Pesan gagal terus], [Retry terbatas + DLQ],
)

*Event vs command:*
- Event = fakta (`PaymentAccepted`).
- Command = permintaan (`ReserveSeat`).
- Jangan memberi nama event untuk perintah.

*Idempotensi consumer:*
- Simpan `message_id`/`operation_id` yang sudah diproses.
- Efek dan penanda deduplikasi harus konsisten.
- Untuk sistem luar, pakai idempotency key provider.

= Kegagalan jaringan
*Setiap panggilan remote:*
- Deadline total + timeout koneksi + timeout request.
- Retry hanya untuk kegagalan sementara.
- Backoff eksponensial + jitter.
- Batas percobaan; jangan retry di semua lapisan.
- Operasi efek samping harus idempoten.

*Hitungan:* 5 lapis × 3 percobaan = `3^5 = 243` percobaan ke dependency terakhir.

*Pola:*
- Circuit breaker: hentikan panggilan saat dependency sakit.
- Bulkhead: pisahkan pool agar satu dependency tidak menghabiskan resource.
- Backpressure: batasi laju masuk.
- Load shedding: tolak request murah lebih dulu saat kapasitas habis.

= Konsistensi dan transaksi
*Pilih level:*
- Local transaction: satu database, ACID.
- Outbox: perubahan bisnis + event dalam satu transaksi.
- Saga: transaksi lokal + kompensasi.
- 2PC: hindari lintas microservices; peserta bisa tertahan.
- Eventual consistency: terima lag, tapi jelaskan ke pengguna.

*Outbox schema:*
`id | aggregate_id | event_type | payload | created_at | published_at`

*Publisher:* baca outbox belum terkirim -> publish -> tandai; retry aman; consumer tetap idempoten.

*Quorum:* `w + r > n` memberi irisan; konflik tetap perlu versi dan aturan resolusi.

= Observability
*Minimum:*
- Structured log + `request_id`/`correlation_id`.
- Metric: p50/p95/p99, error rate, saturation, queue lag.
- Trace: satu request melewati service.
- Dashboard per user journey, bukan hanya per service.
- Alert yang actionable; runbook untuk tiap alert.

*Production signals:*
#table(
  columns: (auto, 1fr),
  [Latency], [p95/p99 per endpoint],
  [Errors], [4xx/5xx, error budget],
  [Saturation], [CPU, memory, pool, disk],
  [Queue], [lag, oldest message, DLQ],
  [DB], [replication lag, slow query, lock],
  [Deploy], [frequency, lead time, MTTR],
)

= Container dan IaC
*Container:*
- Image immutable; tag versi, bukan `latest`.
- Config lewat env/secret; jangan bake secret ke image.
- Health check + resource limit + graceful shutdown.
- Stateless app; state di DB/queue/object storage.

*IaC:*
- Declarative; review plan sebelum apply.
- State di backend bersama + locking.
- Drift dideteksi dan dikoreksi.
- Pipeline: format -> validate -> plan -> apply -> verify.
- Jangan apply perubahan destruktif tanpa cek data/backup.

= Template
*ADR:*
> `Title:` `<keputusan>` · `Status:` proposed/accepted/superseded
> `Context:` `<masalah + constraint>`
> `Decision:` `<pilihan>`
> `Alternatives:` `<A/B/C + alasan ditolak>`
> `Consequences:` `<biaya, risiko, mitigasi>`
> `Review:` `<tanggal/trigger>`

*Postmortem blameless:*
> `Impact:` `<pengguna + durasi>` · `Timeline:` `<UTC>` · `Root cause:` `<mekanisme>` · `Detection:` `<bagaimana tahu>` · `Response:` `<apa yang dilakukan>` · `Lessons:` `<...>` · `Actions:` `<owner + due>`

*Runbook:*
> `Symptom:` `<...>` · `Check:` `<dashboard/log/query>` · `Mitigate:` `<rollback/failover/limit>` · `Escalate:` `<tim>` · `Verify:` `<metrik>`

= Sanity check
- Apakah setiap service punya alasan mandiri untuk ada?
- Apakah data owner jelas dan tidak ada dual write permanen?
- Apakah retry aman dan dibatasi?
- Apakah pengguna mendapat status yang jelas saat pending/gagal?
- Apakah ada jalur rollback untuk migrasi data?
- Apakah metrik menunjukkan pengalaman pengguna, bukan hanya CPU?
- Apakah arsitektur bisa dijelaskan dalam satu gambar dan satu alur gagal?
