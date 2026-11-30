// Diagram alur untuk laporan P12. Semua node memakai ukuran yang sama
// melalui komponen flow/dnode dari lab-report.

#import "@atalariq/lab-report:5.0.0": dnode, flow, edge

#let api-flow() = flow(
  dnode((0, 0), [Client], sub: [curl / browser]),
  edge((0, 0), (1, 0), "-|>"),
  dnode((1, 0), [routes/api.php], sub: [prefix /api]),
  edge((1, 0), (2, 0), "-|>"),
  dnode((2, 0), [throttle:portfolio-api], sub: [60 request/menit]),
  edge((1, 0), (1, 1), "-|>"),
  dnode((0, 1), [Api/ProjectController], sub: [index / show]),
  edge((0, 1), (1, 1), "-|>"),
  dnode((1, 1), [ProjectResource], sub: [field terpilih]),
  edge((1, 1), (2, 1), "-|>"),
  dnode((2, 1), [JSON], sub: [data, links, meta]),
)

#let rate-limit() = flow(
  dnode((0, 0), [Request masuk]),
  edge((0, 0), (0, 1), "-|>"),
  dnode((0, 1), [Key: IP client], sub: [atau user id jika login]),
  edge((0, 1), (0, 2), "-|>"),
  dnode((0, 2), [Counter cache + 1], sub: [CACHE_STORE=database]),
  edge((0, 2), (0, 3), "-|>"),
  dnode((0, 3), [Counter > 60?], sub: [fixed window satu menit]),
  edge((0, 3), (0, 4), "-|>", [Tidak]),
  edge((0, 3), (1, 4), "-|>", [Ya]),
  dnode((0, 4), [Lanjut], sub: [ke controller]),
  dnode((1, 4), [HTTP 429], sub: [Retry-After]),
)

#let resource-shape() = flow(
  dnode((0, 0), [Model Project], sub: [kolom internal + relasi]),
  edge((0, 0), (0, 1), "-|>"),
  dnode((0, 1), [ProjectResource], sub: [field terpilih]),
  edge((0, 1), (0, 2), "-|>"),
  dnode((0, 2), [Response JSON], sub: [data[] + links + meta]),
)

#let message-flow() = flow(
  dnode((0, 0), [Form /contact], sub: [GET]),
  edge((0, 0), (1, 0), "-|>"),
  dnode((1, 0), [Validasi], sub: [nama, email, pesan]),
  edge((1, 0), (2, 0), "-|>"),
  dnode((2, 0), [contact_messages], sub: [is_read = false]),
  edge((0, 0), (0, 1), "-|>"),
  dnode((0, 1), [Admin messages], sub: [index + pagination]),
  edge((0, 1), (1, 1), "-|>"),
  dnode((1, 1), [Detail pesan], sub: [is_read = true]),
)
