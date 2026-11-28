// Diagram alur untuk laporan P13. Semua node memakai ukuran yang sama
// melalui komponen flow/dnode dari lab-report.

#import "@atalariq/lab-report:5.0.0": dnode, flow, edge

#let cache-flow() = flow(
  dnode((0, 0), [Request halaman], sub: [/, /about, /projects]),
  edge((0, 0), (0, 1), "-|>"),
  dnode((0, 1), [Cache::remember], sub: [key + TTL]),
  edge((0, 1), (0, 2), "-|>"),
  dnode((0, 2), [Key ada di cache?], sub: [Cache::has]),
  edge((0, 2), (0, 3), "-|>"),
  edge((0, 2), (1, 2), "-|>"),
  dnode((0, 3), [HIT], sub: [nilai cache dipakai]),
  dnode((1, 2), [MISS], sub: [query database]),
  edge((1, 2), (1, 3), "-|>"),
  dnode((1, 3), [Simpan ke cache], sub: [TTL berlaku]),
)

#let queue-flow() = flow(
  dnode((0, 0), [POST /contact]),
  edge((0, 0), (0, 1), "-|>"),
  dnode((0, 1), [Validasi dan simpan], sub: [contact_messages]),
  edge((0, 1), (0, 2), "-|>"),
  dnode((0, 2), [dispatch job], sub: [response 302]),
  edge((0, 2), (1, 2), "-|>"),
  dnode((1, 2), [Tabel jobs], sub: [baris baru]),
  edge((1, 2), (1, 3), "-|>"),
  dnode((1, 3), [queue:work], sub: [worker terpisah]),
  edge((1, 3), (1, 4), "-|>"),
  edge((1, 3), (2, 4), "-|>", [gagal]),
  dnode((1, 4), [handle()], sub: [Log::info]),
  dnode((2, 4), [failed_jobs], sub: [retry atau flush]),
)
