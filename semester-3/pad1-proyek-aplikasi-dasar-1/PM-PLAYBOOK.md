# PM Playbook: Praktik Lapangan

Playbook ini untuk dipakai saat kerja, bukan dibaca sebagai teori. Isinya ritme PM, cara membuat rencana yang realistis, estimasi man-days, budgeting, risk log, UAT, release, dan checklist 30 hari pertama di PAD2.

Contoh memakai rekonstruksi PAD1: empat peran, sekitar 14 minggu, dengan fase discovery, design, build, UAT, dan closure. Angka yang tidak berasal dari timesheet diberi label **rekonstruksi**.

Di PAD1 saya berada di sisi backend, jadi playbook ini menggabungkan pengamatan
terhadap cara PM bekerja dengan praktik yang akan saya coba saat memegang PM di
PAD2. Bagian yang belum pernah saya jalankan sendiri ditandai sebagai rencana,
bukan pengalaman.

## 1. Peran PM

PM menjaga tiga hal:

1. **Arah:** tujuan, scope, prioritas, dan definisi selesai.
2. **Irama:** rencana mingguan, status, review, dan keputusan.
3. **Bukti:** requirement, keputusan, risiko, UAT, dan release punya jejak.

PM bukan orang yang mengerjakan semua tugas. PM memastikan pekerjaan punya owner, dependency terlihat, dan keputusan tidak menggantung.

## 2. Awal proyek: 90 menit pertama

| Artefak | Isi minimum |
| --- | --- |
| Charter | Tujuan, scope, out-of-scope, stakeholder, milestone, risiko awal |
| Stakeholder map | PO, pengguna, tim, vendor, pihak yang menyetujui |
| RACI | Siapa responsible, accountable, consulted, informed |
| Working agreement | Jam kerja, channel, response time, cara eskalasi |
| Tool stack | Satu task board, satu dokumen keputusan, satu repo |
| Definition of Done | Apa bukti minimum untuk fitur dan dokumen |

| Peran | Arti |
| --- | --- |
| **R** | Mengerjakan |
| **A** | Pemilik keputusan akhir; hanya satu orang per item |
| **C** | Dimintai pendapat sebelum keputusan |
| **I** | Diberi tahu setelah keputusan |

## 3. Rencana realistis dengan man-days

**Urutan:** WBS → work package → owner → dependency → effort → duration → buffer.

- **Effort** = jumlah hari-orang yang dibutuhkan.
- **Duration** = waktu kalender setelah memperhitungkan parallelisme, dependency, cuti, dan utilization.
- **Cost** = effort × rate + overhead + contingency.

### Contoh rekonstruksi PAD1

Kapasitas kasar:

```text
4 orang × 14 minggu × 3,5 hari efektif = 196 man-days
```

Alokasi ilustratif:

| Fase | Man-days |
| --- | ---: |
| Discovery dan requirement | 20 |
| UI/UX dan design system | 30 |
| Backend dan frontend | 80 |
| QA, UAT, dan revisi | 30 |
| PM, koordinasi, dokumentasi | 20 |
| Contingency | 16 |
| **Total** | **196** |

Build check:

```text
3 developer × 0,8 utilization = 2,4 orang efektif
80 man-days / 2,4 = 33,3 hari kerja
```

33 hari kerja masih muat dalam 14 minggu, tetapi hanya jika dependency dan UAT tidak menumpuk. Kalau UAT baru mulai 27 November, buffer revisi tinggal sekitar satu minggu.

### Budget

```text
cost = total man-days × rate per man-day
     = 196 × <rate>
```

Jika `<rate>` = Rp500.000, contoh lengkapnya:

| Komponen | Perhitungan | Nilai |
| --- | --- | ---: |
| Base cost | 196 × Rp500.000 | Rp98.000.000 |
| Overhead 15% | 15% × Rp98.000.000 | Rp14.700.000 |
| Contingency 10% | 10% × Rp98.000.000 | Rp9.800.000 |
| **Cost baseline** | base + overhead + contingency | **Rp122.500.000** |
| Management reserve 5% | 5% × Rp122.500.000 | Rp6.125.000 |
| **Total budget** | baseline + reserve | **Rp128.625.000** |

Ini **contoh ilustratif**, bukan biaya proyek sebenarnya. Kalau `<rate>` berbeda,
ganti satu angka itu; persentasenya tetap.

- Overhead: perangkat, cloud, lisensi, transport.
- Contingency: 10 sampai 20 persen untuk risiko yang belum teridentifikasi.
- Management reserve: khusus keputusan manajemen, bukan dipakai tim tanpa izin.
- Cost baseline: anggaran yang disetujui; perubahan setelah baseline harus lewat change control.

### Kesalahan estimasi

- Menyamakan effort dengan duration.
- Menganggap semua orang 100 persen tersedia.
- Menyembunyikan padding di dalam estimasi task.
- Tidak menghitung review, UAT, dan revisi.
- Menggunakan satu angka, bukan rentang.

## 4. Ritme harian dan mingguan

### Harian

| Waktu | Aktivitas | Output |
| --- | --- | --- |
| 08:30 | Triase pesan dan board | Daftar blocker baru |
| 09:00 | Standup 15 menit | Blocker, dependency, keputusan |
| 09:30 | Unblock | Keputusan atau eskalasi |
| 11:00 | Sinkronisasi stakeholder | Scope dan prioritas jelas |
| 13:00 | Review artefak atau PR | Feedback atau approval |
| 15:00 | Update board dan dokumen | Status yang bisa diaudit |
| 16:30 | Rencana besok | Tiga prioritas utama |

Sisakan satu sampai dua jam tanpa meeting untuk kerja yang butuh fokus. PM yang
setiap jam masuk meeting biasanya hanya mencatat masalah, bukan menyelesaikannya.

### Mingguan

| Waktu | Aktivitas | Output |
| --- | --- | --- |
| Senin pagi | Plan the week | Prioritas, owner, dependency, risiko |
| Rabu | Unblock check | Keputusan atau eskalasi |
| Kamis | Evidence check | Demo, test, dokumen, PR |
| Jumat | Weekly report | Progress, risiko, keputusan, next week |

**Weekly report minimum:**

- Progress vs target.
- Apa yang selesai, dengan bukti.
- Apa yang meleset, dan mengapa.
- Risiko dan issue baru.
- Keputusan yang dibutuhkan.
- Rencana pekan depan.

Contoh isi:

> **Progress:** 3 dari 4 fitur selesai. **Evidence:** PR #12, demo 24 Oktober.
> **Missed:** filter produk mundur dua hari karena data uji belum siap.
> **Risk:** UAT baru mulai 27 November, buffer revisi tinggal satu minggu.
> **Decision needed:** apakah filter draft/non-draft masuk rilis pertama?
> **Next week:** selesaikan filter, uji regresi, siapkan script UAT.

## 5. Task board

Satu board saja. Kolom:

```text
Backlog → Ready → In Progress → Review → Done
```

Aturan:

- Setiap item punya owner dan acceptance criteria.
- WIP limit per kolom.
- Item yang blocked diberi alasan dan tanggal review.
- “Done” berarti bukti ada, bukan “sudah dikerjakan”.

| Kolom | Arti |
| --- | --- |
| Backlog | Ide atau pekerjaan yang belum siap |
| Ready | Scope, owner, dan acceptance criteria sudah jelas |
| In Progress | Sedang dikerjakan |
| Review | Menunggu review atau QA |
| Done | Memenuhi Definition of Done dan buktinya ada |

## 6. Risk, issue, dan decision log

**Risk** belum terjadi. **Issue** sudah terjadi.

Risk register:

| Field | Isi |
| --- | --- |
| ID | R-01 |
| Risk | Apa yang bisa salah |
| Probability | Low/medium/high |
| Impact | Low/medium/high |
| Score | P × I |
| Response | Avoid/transfer/mitigate/accept |
| Owner | Satu nama/peran |
| Trigger | Kapan risiko dianggap muncul |
| Review | Tanggal review |

Decision log:

| Field | Isi |
| --- | --- |
| ID | D-01 |
| Decision | Apa yang diputuskan |
| Context | Masalah dan constraint |
| Alternatives | Pilihan yang ditolak |
| Consequences | Biaya/risiko |
| Owner | Siapa yang memutuskan |
| Date | Tanggal |
| Review | Kapan dievaluasi |

Contoh risk:

| Field | Isi |
| --- | --- |
| ID | R-01 |
| Risk | UAT baru dimulai mendekati akhir semester |
| Probability | High |
| Impact | High |
| Score | 9 |
| Response | Mitigate: jadwalkan UAT dua minggu sebelum freeze, siapkan buffer revisi 15% |
| Owner | PM |
| Trigger | Tanggal UAT bergeser melewati batas yang disepakati |
| Review | Setiap Jumat |

Contoh decision:

| Field | Isi |
| --- | --- |
| ID | D-01 |
| Decision | Bekukan kontrak API sebelum integrasi frontend |
| Context | Perubahan kontrak setelah integrasi memaksa revisi di dua sisi |
| Alternatives | Integrasi paralel tanpa kontrak beku |
| Consequences | Frontend menunggu sebentar, tetapi rework berkurang |
| Owner | PM dan BE |
| Date | Awal fase build |
| Review | Saat UAT |

## 7. Kualitas dan UAT

**Sebelum UAT:**

- Acceptance criteria per fitur.
- Test case dengan langkah dan hasil yang diharapkan.
- Data uji dan environment.
- Peserta dan jadwal.
- Form catatan temuan.

**Saat UAT:**

- Jelaskan tugas, bukan cara memakai.
- Catat pass/fail, waktu, error, dan kutipan.
- Jangan membela desain; catat masalah.

**Setelah UAT:**

- Prioritaskan temuan: blocker, high, medium, low.
- Tentukan owner dan tanggal perbaikan.
- Minta sign-off PO untuk scope yang diterima.
- Perbarui release checklist.

| Severity | Arti |
| --- | --- |
| Blocker | Tidak bisa dirilis |
| High | Harus diperbaiki sebelum rilis |
| Medium | Bisa menyusul dengan catatan |
| Low | Nice to have |

## 8. Release checklist

- Version lock: API, web, mobile, kontrak.
- Tag dan changelog sesuai versi.
- Regression test lulus.
- Migration dan backup siap.
- Rollback plan diuji.
- Monitoring dan alert aktif.
- Release notes untuk PO.
- Sign-off UAT.
- Arsip build dan commit hash.

| Area | Yang dicek |
| --- | --- |
| Versi | Tag, kontrak, dan changelog menunjuk versi yang sama |
| Data | Migration, backup, dan restore |
| Kode | CI hijau, image atau build tersedia |
| Operasi | Health check, log, metric, dan alert |
| Rollback | Langkah dan trigger jelas |

## 9. Komunikasi tim

- **PO:** keputusan scope, prioritas, acceptance.
- **BE:** kontrak API, data, error, deployment.
- **FE:** kontrak, state, UX, responsive.
- **UI/UX:** flow, design system, usability.
- **QA:** acceptance, test case, bug severity.

Aturan:

- Satu channel untuk keputusan.
- Keputusan penting ditulis, bukan hanya di chat.
- Eskalasi jika blocker lebih dari satu hari.
- Jangan memakai chat pribadi sebagai satu-satunya arsip.

## 10. PAD2: 30 hari pertama

### Pekan 1

- Charter, stakeholder map, RACI, working agreement.
- Audit repo, dokumen, dan tool yang ada.
- Tetapkan satu task board dan satu decision log.
- Buat risk register awal.
- Sepakati Definition of Done.

### Pekan 2

- WBS dan estimasi man-days.
- Capacity plan dan dependency map.
- Weekly report pertama.
- Review requirement dan acceptance criteria.

### Pekan 3

- UAT plan dan test case.
- Release checklist.
- Review risiko dan blocker.
- Cek evidence setiap item “Done”.

### Pekan 4

- Demo internal.
- Perbaiki proses berdasarkan retrospektif.
- Siapkan baseline berikutnya.

## 11. Template

**Weekly report:**

> Progress · Evidence · Missed · Risk · Decision needed · Next week

**Risk:**

> `R-01` · Risk · P · I · Score · Response · Owner · Trigger · Review

**Decision:**

> `D-01` · Decision · Context · Alternatives · Consequences · Owner · Date · Review

**UAT finding:**

> `UAT-01` · Task · Expected · Actual · Severity · Owner · Due · Status

**Release:**

> Version · Tag · Contract · Changelog · Test · Migration · Rollback · Sign-off

## 12. Checklist “apa buktinya?”

- Apakah item punya owner?
- Apakah acceptance criteria jelas?
- Apakah test/demo bisa dijalankan?
- Apakah dokumen versinya benar?
- Apakah keputusan tercatat?
- Apakah risiko punya review date?
- Apakah UAT punya sign-off?
- Apakah release bisa diulang orang lain?

## 13. Sumber

- Weekly report PAD1 dan chat group PAD, digunakan sebagai konteks.
- Audit repo `citra-productions`, API, web, dan mobile.
- PMBOK 7 untuk istilah inti.
- Praktik man-days, capacity planning, risk register, dan UAT.
