# Roadmap: Interoperabilitas

Rencana mencuri start sebelum kuliah dimulai. Lanjutan alami dari Arsitektur
Perangkat Lunak semester 3 (client-server, broker, event-driven), dan pasangan
praktisnya kemungkinan PSAIT.

## Model mental inti

- **Interoperabilitas punya lapisan.** Teknis (protokol dan transport),
  sintaksis (format data seperti JSON, XML, Protobuf), semantik (dua sistem
  memaknai data yang sama dengan arti yang sama), dan organisasi (proses dan
  kesepakatan). Kebanyakan kegagalan integrasi terjadi di lapisan semantik.
- **Kontrak lebih penting dari implementasi.** OpenAPI, AsyncAPI, skema
  Protobuf, atau WSDL adalah janji publik. Versi dan kompatibilitas mundur
  menentukan apakah konsumen lama tetap jalan.
- **Sinkron atau asinkron.** Request-response (REST, gRPC) memasangkan waktu
  kedua pihak. Messaging dan event memisahkannya, dengan harga konsistensi
  eventual dan pelacakan yang lebih sulit.
- **REST adalah gaya arsitektur, bukan "JSON lewat HTTP".** Batasan Fielding:
  client-server, stateless, cacheable, uniform interface, layered system.
- **Pola integrasi berulang.** Message channel, translator, router, dan
  idempotent receiver muncul lagi dan lagi dengan nama produk yang berbeda.

## Bacaan untuk curi start

1. Roy T. Fielding, *Architectural Styles and the Design of Network-based
   Software Architectures*, disertasi, UC Irvine, 2000. Bab 5 tentang REST.
2. Gregor Hohpe dan Bobby Woolf, *Enterprise Integration Patterns* (2003).
3. Martin Kleppmann, *Designing Data-Intensive Applications* (2017), bab 4
   tentang encoding dan evolusi skema.

## Ide konten Learn in Public

- Satu data, tiga format: payload yang sama dalam JSON, XML, dan Protobuf, lalu
  apa yang terjadi saat skemanya berubah.
- "API saya RESTful?" Mengaudit API proyek sendiri terhadap batasan Fielding.
- Menghubungkan dua layanan yang tidak saling kenal dengan satu pola dari EIP.
