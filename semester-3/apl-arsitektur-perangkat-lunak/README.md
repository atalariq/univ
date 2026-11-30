# Arsitektur Perangkat Lunak

Folder `apl-arsitektur-perangkat-lunak`, semester 3.

## Overview

Mata kuliah ini membahas keputusan arsitektur pada level sistem. Catatan pertemuan 1 membedakan arsitektur dari desain detail dan menempatkan quality attribute sebagai bahan pertimbangan utama. Pertemuan 2 membahas layered architecture beserta lima prinsip aksesnya dan varian PCBMER. Pertemuan 3 membahas architectural pattern, client-server, dan broker, lalu pertemuan 4 sampai 6 berurutan membahas security, container, dan Infrastructure as Code.

Pertemuan 7 dipakai untuk UTS. Pertemuan 8 sampai 11 berisi group assessment: delapan deck produk nyata dinilai, yaitu KAI, GitLab, Steam, Halodoc, Wikipedia, WordPress, Moodle, dan Traveloka. Pertemuan 12 membandingkan monolith, modular monolith, service-based, dan microservices, sedangkan pertemuan 13 membahas event-driven architecture.

Materi berasal dari dua kumpulan deck di `00-materials/`: catatan kuliah CSSE6400 dari University of Queensland dan deck dosen `arpl-p1` sampai `arpl-p6`. Catatan lengkap ada di [`NOTES.md`](NOTES.md), peta bahan dan keputusan cepat di [`ARCHITECTURE-QUICKREF.md`](ARCHITECTURE-QUICKREF.md), referensi kerja di [`quickref.typ`](quickref.typ) dengan versi Markdown [`QUICKREF.md`](QUICKREF.md), serta ringkasan hafalan di [`cheatsheet.typ`](cheatsheet.typ).

## Pertemuan

| Nomor | Topik | Status | Tanggal |
| --- | --- | --- | --- |
| 1 | Introduction | catatan | 2026-09-24 iirc |
| 2 | Layered Architecture | catatan | 2026-11-23 iirc |
| 3 | Introduction to Patterns | catatan | 2026-11-23 iirc |
| 4 | Security | catatan | 2026-11-23 iirc |
| 5 | Container | catatan | 2026-11-23 iirc |
| 6 | Infrastructure as Code | catatan | 2026-11-23 iirc |
| 7 | Ujian Tengah Semester | catatan | 2026-11-23 iirc |
| 8 | Group Assessment I | catatan | 2026-11-09 iirc |
| 9 | Group Assessment II | catatan | 2026-11-24 iirc |
| 10 | Group Assessment III | catatan | 2026-11-24 iirc |
| 11 | Group Assessment Presentation | catatan | 2026-11-24 iirc |
| 12 | Monolith dan Microservices | catatan | 2026-11-23 iirc |
| 13 | Event-Driven Architecture | catatan | 2026-11-23 iirc |

## Materi

- `00-materials/csse.uq.local/w11a-distributed3.pdf`
- `00-materials/csse.uq.local/w11b-deployment.slides.pdf`
- `00-materials/csse.uq.local/w11c-decompose-monolith.slides.pdf`
- `00-materials/csse.uq.local/w12-technical-documentation.pdf`
- `00-materials/csse.uq.local/w1a-architecture.pdf`
- `00-materials/csse.uq.local/w1b-layered.pdf`
- `00-materials/csse.uq.local/w1x.pdf`
- `00-materials/csse.uq.local/w2a-security.pdf`
- `00-materials/csse.uq.local/w2b-architecture_views.pdf`
- `00-materials/csse.uq.local/w2c-adr.pdf`
- `00-materials/csse.uq.local/w2d-pipeline.pdf`
- `00-materials/csse.uq.local/w2x.pdf`
- `00-materials/csse.uq.local/w3a-containers.pdf`
- `00-materials/csse.uq.local/w3b-microkernel.pdf`
- `00-materials/csse.uq.local/w3x.pdf`
- `00-materials/csse.uq.local/w4a-iac.pdf`
- `00-materials/csse.uq.local/w4b-service-based.pdf`
- `00-materials/csse.uq.local/w4x.pdf`
- `00-materials/csse.uq.local/w5a-distributed1.pdf`
- `00-materials/csse.uq.local/w5b-event_driven_architecture.pdf`
- `00-materials/csse.uq.local/w5x.pdf`
- `00-materials/csse.uq.local/w6a-distributed1.pdf`
- `00-materials/csse.uq.local/w6b-microservices.slides.pdf`
- `00-materials/csse.uq.local/w6x.pdf`
- `00-materials/csse.uq.local/w7a-distributed2.pdf`
- `00-materials/csse.uq.local/w7b-serverless.slides.pdf`
- `00-materials/csse.uq.local/w7x.pdf`
- `00-materials/csse.uq.local/w8a-distributed2.pdf`
- `00-materials/csse.uq.local/w8b-monitoring-logging.slides.pdf`
- `00-materials/csse.uq.local/w8x.pdf`
- `00-materials/csse.uq.local/w9a-distributed2.pdf`
- `00-materials/csse.uq.local/w9b-distributed3.pdf`
- `00-materials/from-elok.local/arpl-p1-introduction.pdf`
- `00-materials/from-elok.local/arpl-p2-layered.pdf`
- `00-materials/from-elok.local/arpl-p3-architectural-patterns.pdf`
- `00-materials/from-elok.local/arpl-p4-security.pdf`
- `00-materials/from-elok.local/arpl-p5-containers.pdf`
- `00-materials/from-elok.local/arpl-p6-iac.pdf`

## Status

Dari 13 pertemuan, semuanya sudah punya catatan. Materi sepanjang semester ada di `00-materials/`, 38 berkas.

