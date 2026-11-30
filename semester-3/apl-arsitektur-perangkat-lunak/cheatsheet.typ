#import "@preview/fletcher:0.6.0": diagram, node, edge

#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 7mm, y: 7mm),
  columns: 3,
)
#set text(font: ("Liberation Sans", "DejaVu Sans"), size: 8.2pt, lang: "id")
#set par(leading: 0.58em, spacing: 0.36em, justify: false)
#set heading(numbering: none)
#set list(indent: 0.75em, body-indent: 0.28em, spacing: 0.16em)
#set table(inset: 1.2pt, stroke: none)

#let h(body) = block(above: 0.65em, below: 0.2em)[
  #text(size: 10pt, weight: "bold")[#body]
  #v(-0.2em)
  #line(length: 100%, stroke: 0.65pt + black)
]

#let trap(body) = block(above: 0.18em, below: 0.18em)[
  #text(size: 7pt, weight: "bold")[TRAP] #body
]

#let fig(body, caption: none) = block(stroke: 0.35pt + black, inset: 3pt, width: 100%)[
  #body
  #if caption != none {
    v(-0.1em)
    text(size: 6.8pt, style: "italic")[#caption]
  }
]

#align(center)[
  #text(size: 12pt, weight: "bold")[APL · EXAM]
  #linebreak()
  #text(size: 7pt)[Arsitektur Perangkat Lunak]
]
#v(0.2em)

= Peta breadth

#table(
  columns: (auto, 1fr),
  [Arsitektur], [Gaya, batas, data, deployment],
  [Desain], [Layer, pola, information hiding],
  [EDA], [Broker/mediator, queue/stream, outbox],
  [DS I], [Fallacy, reliability, retry, scaling],
  [DS II], [Replication, partition, quorum, ACID],
  [DS III], [Consistency, consensus, 2PC, CAP],
  [IaC], [Declarative, state, drift, pipeline],
)

*Jembatan:* kotak = tanggung jawab; panah = komunikasi; silinder = pemilik data.

= Arsitektur vs desain

- *Arsitektur:* struktural, strategis, mahal, trade-off besar.
- *Desain:* taktis, algoritma/UI/class, trade-off kecil.
- *FR:* kemampuan sistem. *QA:* cara sistem bekerja; harus terukur.
- *Domain vs technical partitioning:* bisnis vs UI/logika/data.

= Gaya arsitektur

#table(
  columns: (auto, 1fr, 1fr),
  [Gaya], [Kekuatan], [Biaya],
  [Layered], [Tiap lapisan bisa diganti], [Latensi, boilerplate],
  [Pipeline], [Filter bisa diganti], [Alur bercabang],
  [Microkernel], [Inti + plugin], [Kontrak plugin],
  [Service-based], [Lebih sederhana], [Database bersama],
  [Monolith], [Transaksi lokal], [Satu rilis],
  [Modular monolith], [Batas tegas], [Tooling/disiplin],
  [Microservices], [Deploy mandiri], [Jaringan, observability],
)

#fig(
  diagram(
    node((0,0), [Monolith], shape: rect, inset: 2pt),
    node((1,0), [Modular], shape: rect, inset: 2pt),
    node((0,1), [Service-based], shape: rect, inset: 2pt),
    node((1,1), [Microservices], shape: rect, inset: 2pt),
    edge((0,0), (1,0), "->"),
    edge((0,0), (0,1), "->"),
    edge((1,0), (1,1), "->"),
    edge((0,1), (1,1), "->"),
  ),
  caption: [Spektrum otonomi: semakin kanan, semakin mandiri dan semakin mahal operasionalnya.],
)

= Layered: 5 prinsip

1. *Layer isolation:* interface, bukan implementasi.
2. *Neighbour communication:* hanya tetangga.
3. *Downward dependency:* atas ke bawah.
4. *Upward notification:* callback/event.
5. *Sidecar spanning:* logging/monitoring.
- Closed layer = lewati semua; open layer = boleh lompat.
- PCBMER: Controller, Bean, Mediator, Entity, Resource.
- Biaya: latensi, DTO/mapper, disiplin review.

= Service-based

- Domain service coarse-grained; UI lewat API; DB sering bersama.
- *Independent Service Principle:* tidak bergantung service lain.
- *API Abstraction Principle:* API menyembunyikan implementasi.
- Ekstensi: pisah DB/UI, tambah API layer.
- 6-12 domain service; angka bukan batas keras.
- DB bersama: ownership per tabel; jika semua menulis semua, batas bocor.

= Monolith dan microservices

- *Bounded context:* batas model/istilah. Bounded context ≠ service.
- *Cohesion:* satu proses bisnis. *Independence:* tidak bergantung implementasi lain.
- *DDD Paradox:* services are bounded contexts; bounded contexts are not necessarily services.
- *Entity service anti-pattern:* service per tabel → chatty.
- *API gateway:* auth, routing, rate limit.
- *Choreography:* reaksi event; *orchestration:* satu pengatur alur.
- Microservices ditolak jika hanya pipeline lambat/batas domain belum stabil.

= Migrasi dan deployment

- *Strangler Fig:* pindah alur bertahap.
- *Atomic:* ganti fungsi satu service penuh. *Stepwise:* satu per satu.
- *Macroservice:* >1 domain/berbagi DB. *Nanoservice:* terlalu kecil.
- Deployment: recreate, rolling, blue-green, canary, shadow, A/B.
- Shadow: observasi traffic; jangan duplikasi efek tulis.

= EDA

- *Event:* fakta (`PaymentAccepted`). *Command:* permintaan (`ReserveSeat`).
- *Broker:* dumb pipe; *mediator:* smart pipe.
- Broker untuk reaksi independen; mediator untuk alur/state/recovery.
- *Queue:* bagi kerja. *Stream:* riwayat/replay.
- *Idempotensi:* ulang tidak mengubah efek akhir.
- *Outbox:* perubahan bisnis + event dalam satu transaksi lokal.
- *Poison message:* receiver gagal terus; *poison pill:* pesan berhenti.

#fig(
  diagram(
    node((0,0), [Producer], shape: rect, inset: 2pt),
    node((1,0), [Broker], shape: rect, inset: 2pt),
    node((2,0), [Consumer A], shape: rect, inset: 2pt),
    node((2,1), [Consumer B], shape: rect, inset: 2pt),
    edge((0,0), (1,0), "->"),
    edge((1,0), (2,0), "->"),
    edge((1,0), (2,1), "->"),
  ),
  caption: [Broker: satu event, banyak consumer independen. Mediator menambah state dan urutan.],
)

#table(
  columns: (auto, 1fr),
  [Beberapa worker], [Queue + competing consumers],
  [Semua consumer lihat event], [Pub/sub atau stream],
  [Butuh riwayat], [Stream + retensi],
  [Publish gagal setelah commit], [Outbox],
  [Urutan penting], [Partisi per entity + versi],
  [Pesan gagal], [Retry terbatas + DLQ],
)

= Distributed Systems I

*8 fallacy:* jaringan andal; latensi nol; bandwidth tak terbatas; jaringan aman; topologi tetap; satu administrator; transport cost nol; jaringan homogen.

- *Reliability:* bekerja sesuai harapan. *Availability:* bisa diakses. *Fault tolerance:* tetap jalan saat komponen gagal.
- *Vertical scaling:* perbesar mesin; *horizontal:* tambah mesin.
- *Auto-scaling:* target, min/max, policy, health check.
- Timeout + deadline; retry terbatas + backoff + jitter; idempotensi.
- Retry di semua lapis: `3^5 = 243`.

= Distributed Systems II

#table(
  columns: (auto, 1fr),
  [Leader-follower sinkron], [Aman, lebih lambat],
  [Asinkron], [Cepat, follower tertinggal],
  [Multi-leader], [Beberapa lokasi menulis; konflik],
  [Leaderless + quorum], [`w + r > n`; perlu versi],
  [Partisi rentang], [Query rentang; hotspot],
  [Partisi hash], [Merata; query rentang mahal],
)

- ACID: atomicity, consistency, isolation, durability.
- Read Committed bisa beda dalam satu transaksi; Serializable bisa retry.
- `n=3,w=2,r=2` → `2+2>3`; irisan bukan bebas konflik.

= Distributed Systems III

#table(
  columns: (auto, 1fr),
  [Eventual consistency], [Akhirnya setuju; kapan?],
  [Read-your-writes], [Penulis melihat perubahan],
  [Monotonic reads], [Tidak kembali versi lama],
  [Causal ordering], [Efek setelah penyebab],
  [Linearisability], [Urutan waktu nyata],
  [Serializability], [Setara urutan serial],
)

- Consensus: uniform agreement, integrity, validity, termination.
- Raft: mayoritas; tanpa mayoritas tidak commit.
- 2PC: prepare → commit/abort; peserta bisa tertahan.
- Saga: transaksi lokal + kompensasi.
- CAP: saat partisi, konsistensi kuat vs semua request sukses.

= IaC

- *Infrastructure Code:* kode resource. *IaC:* praktik mengelola seperti software.
- *Declarative:* keadaan diinginkan; *imperative:* langkah.
- *Everything as Code; Version Control; Automation; Code Reuse; Testing.*
- *Drift:* aktual ≠ kode. *Snowflake:* mesin unik.
- State di backend bersama + locking; jangan commit state.

= Review dan trap

#table(
  columns: (auto, 1fr),
  [Unit deploy], [Apa yang dirilis bersama?],
  [Data owner], [Sumber kebenaran?],
  [Request path], [UI → service → storage],
  [Failure path], [Komponen mati/lambat?],
  [Contract], [Dua versi bisa jalan?],
  [Metric], [p95, error, lag, MTTR],
)

#trap[Bounded context ≠ service.]
#trap[Container terpisah ≠ deploy mandiri.]
#trap[Outbox ≠ exactly-once; consumer tetap idempoten.]
#trap[Quorum ≠ bebas konflik.]
#trap[Event ≠ command.]
#trap[Linearisability ≠ serializability.]
#trap[CAP hanya saat partisi.]
#trap[Retry di semua lapis = badai.]

= Micro-example

- `n=3,w=2,r=2`: `w+r>n`; dua penulisan tetap perlu resolusi.
- 5 lapis × 3 retry = `3^5 = 243`; batasi retry + deadline.
- Payment timeout: pending + idempotency key + rekonsiliasi.
- GitHub 2018: 43 detik putus → failover lintas region → 24 jam 11 menit.
- Shopify: modular monolith, 1.000+ developer, batas diuji.
- Stripe: Charges/Tokens → Sources → PaymentIntents; migrasi ~2 tahun.
- Amazon: timeout + backoff + jitter + idempotensi.

= Glosarium

#table(
  columns: (auto, 1fr),
  [SLA/SLO], [Janji/target layanan],
  [p95], [95% request lebih cepat],
  [Hot partition], [Satu partisi sibuk],
  [Replication lag], [Follower tertinggal],
  [Quorum], [Suara minimum],
  [DLQ], [Dead-letter queue],
  [Backpressure], [Batasi laju masuk],
  [Idempotency key], [Identitas operasi],
)

= Pola klasik

#table(
  columns: (auto, 1fr, 1fr),
  [Pola], [Kapan], [Biaya],
  [Client-server], [Data terpusat], [Server jadi titik gagal],
  [Broker], [Client tak tahu lokasi server], [Broker kritis],
  [Pipeline], [Alur data satu arah], [Kurang untuk interaksi],
  [MVC], [UI/logika dipisah], [Controller membengkak],
  [Microkernel], [Plugin/variasi fitur], [Kontrak plugin],
  [Layered], [Tanggung jawab per lapisan], [Latensi/boilerplate],
)

= Security dan container

- *Security principles:* least privilege; defense in depth; fail safe; complete mediation; economy of mechanism.
- Validasi input di boundary; encode output; hash password; rotasi secret; jangan secret di image.
- *Container:* image immutable; tag versi; config env/secret; health check; resource limit; graceful shutdown; stateless app.
- *IaC:* plan sebelum apply; state backend + locking; drift dideteksi; jangan apply destruktif tanpa backup.

= AI/agentic architecture

#table(
  columns: (auto, 1fr),
  [Gateway], [Satu pintu auth, kuota, routing, fallback, log],
  [RAG], [Prompt-only untuk korpus kecil; retrieval + rerank untuk besar],
  [Tools], [Kecil, bertipe, idempoten; read-only default],
  [Approval], [Aksi ireversibel butuh manusia + blast radius],
  [Guardrail], [Input/output classifier, allowlist, sandbox],
  [Eval], [Holdout, pass/fail, kalibrasi judge],
  [Trace], [Model, prompt, tool, token, biaya, status],
)

#trap[AI gateway bukan guardrail; ia titik audit dan penegakan.]
#trap[Outbox menjamin event tercatat, bukan exactly-once.]
#trap[Prompt injection tidak hilang dengan satu classifier.]
#trap[Agent tanpa budget/timeout = runaway cost.]

= Capacity dan review

- QPS = request/detik; peak = rata-rata × peak factor.
- Storage = item × ukuran × replika × retensi.
- Worker = QPS × waktu proses / target utilization.
- `concurrency = throughput × latency`.
- Availability 99,9% ≈ 43 menit/bulan; 99,99% ≈ 4 menit/bulan.
- Review: unit deploy, data owner, request path, failure path, contract, metric.
- Runbook: symptom, check, mitigate, escalate, verify.

= Satu kalimat

Sebut gaya, unit deploy, pemilik data, satu jalur gagal, trade-off, dan metrik yang membuktikan keputusan.

= Views dan ADR

*4+1 views:* logical, process, development, physical, scenarios.
*C4:* context → container → component → code.

*ADR:* Title · Status · Context · Decision · Alternatives · Consequences · Review.

= API design

#table(
  columns: (auto, 1fr),
  [GET], [Aman, idempoten],
  [PUT], [Idempoten, ganti resource],
  [PATCH], [Parsial; hati-hati konflik],
  [POST], [Buat/aksi; perlu idempotency jika retry],
  [DELETE], [Efek idempoten],
)

- Status: 2xx sukses; 400 input; 401/403 auth; 404; 409 konflik; 422 validasi; 429 rate limit; 5xx server.
- Error payload: `code`, `message`, `request_id`, `retryable`.
- Pagination cursor; versioning additive dulu.

= Observability

- Structured log + correlation ID.
- Metric: p50/p95/p99, error rate, saturation, queue lag.
- Trace: satu request lintas service.
- Alert actionable + runbook.
- Dashboard per user journey, bukan per service.

= Trap tambahan

#trap[Container terpisah bukan deploy mandiri.]
#trap[Shared DB tanpa ownership = coupling.]
#trap[Rantai sinkron panjang menurunkan availability.]
#trap[Entity service = chatty.]
#trap[Event tanpa idempotensi = duplikat.]
#trap[Retry di semua lapis = badai.]
#trap[Failover otomatis belum tentu dipahami aplikasi.]
#trap[Menilai arsitektur dari logo, bukan bukti.]

= System design steps

1. Scope: pengguna, use case, read/write ratio.
2. High-level: client → API → service → data.
3. Core: API, schema, ownership, consistency.
4. Bottleneck: hot key, N+1, lock, fan-out.
5. Scale: cache, replica, partition, queue.
6. Failure: timeout, retry, idempotensi, DLQ.
7. Operate: metric, log, trace, alert, runbook.

= Pilihan arsitektur

#table(
  columns: (auto, 1fr),
  [Tim kecil, domain baru], [Monolith/modular],
  [Batas tegas, satu deploy], [Modular monolith],
  [Domain deploy terpisah], [Service-based],
  [Otonomi rilis/scaling], [Microservices],
  [Reaksi independen], [Broker],
  [Proses bercabang], [Mediator],
)

= Istilah

#table(
  columns: (auto, 1fr),
  [Bounded context], [Batas model/istilah],
  [Cohesion], [Satu proses bisnis],
  [Independence], [Tidak bergantung implementasi],
  [Strangler], [Migrasi bertahap],
  [Outbox], [Event + bisnis satu transaksi],
  [Saga], [Transaksi lokal + kompensasi],
  [Quorum], [Irisan replika],
  [Idempotent], [Aman diulang],
)

= Review questions

- Apa unit deploy dan pemilik data?
- Bagaimana alur request dari UI ke storage?
- Apa yang terjadi jika satu komponen mati/lambat?
- Apakah kontrak kompatibel saat dua versi berjalan?
- Apa trade-off yang diterima?
- Metrik apa yang membuktikan keputusan?
- Di mana rollback dan runbook?

= Micro-example

- `n=3,w=2,r=2`: `w+r>n`; konflik tetap perlu aturan.
- 5 lapis × 3 retry = `3^5 = 243`.
- Payment timeout: pending + idempotency key + rekonsiliasi.
- GitHub 2018: 43 detik → 24 jam 11 menit.
- Shopify: modular monolith, 1.000+ developer.
- Stripe: Charges/Tokens → Sources → PaymentIntents.

= Formula

- `WIP = throughput × cycle time`.
- `availability = uptime / total time`.
- `p95` = 95% request di bawah nilai.
- `3^5 = 243`.
- `w + r > n`.
- `concurrency = throughput × latency`.

= Pola jawaban arsitektur

1. *Constraint:* tim, beban, konsistensi, deployment.
2. *Gaya:* satu pilihan, bukan daftar.
3. *Data:* pemilik dan konsistensi.
4. *Gagal:* satu jalur dan mitigasi.
5. *Trade-off:* biaya operasional.
6. *Metrik:* p95, error, lag, MTTR.

*Contoh:* “Untuk 4 tim dan integrasi gagal, modular monolith lebih dulu; batas modul diuji, lalu satu alur diekstrak dengan Strangler Fig. Microservices ditunda sampai ada alasan deploy mandiri.”

= Trap ujian tambahan

- Menyebut microservices tanpa unit deploy.
- Menganggap bounded context = service.
- Menganggap outbox = exactly-once.
- Menganggap quorum = bebas konflik.
- Menganggap CAP = pilih dua huruf.
- Menganggap retry = reliability.
- Menganggap cache = konsistensi.
- Menganggap diagram = bukti arsitektur.
