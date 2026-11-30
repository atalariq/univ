#set page(paper: "a4", margin: (x: 18mm, y: 16mm))
#set text(font: ("Liberation Sans", "DejaVu Sans"), size: 10pt, lang: "id")
#set par(leading: 0.72em, spacing: 0.55em, justify: true)
#set heading(numbering: none)
#set list(indent: 1em, body-indent: 0.35em, spacing: 0.25em)
#set table(inset: 2.2pt, stroke: 0.3pt + rgb("#d0d7de"))
#let blue = rgb("#1f5f8b")
#let amber = rgb("#9a6200")
#let red = rgb("#9b1c1c")
#let h(body) = block(above: 1.2em, below: 0.45em)[
  #text(size: 14pt, weight: "bold", fill: blue)[#body]
  #v(-0.25em)
  #line(length: 100%, stroke: 0.8pt + blue)
]
#let note(body) = block(fill: rgb("#eef5fb"), stroke: (left: 3pt + blue), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]
#let warn(body) = block(fill: rgb("#fff7e6"), stroke: (left: 3pt + amber), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]
#let danger(body) = block(fill: rgb("#fff1f0"), stroke: (left: 3pt + red), inset: (x: 7pt, y: 5pt), radius: 1pt, width: 100%)[#body]

#align(center)[
  #text(size: 21pt, weight: "bold", fill: blue)[Praktikum Pemrograman Web Lanjut]
  #linebreak()
  #text(size: 10pt, fill: rgb("#555"))[Rangkuman Konsep Satu Semester]
  #linebreak()
  #text(size: 8pt, fill: rgb("#777"))[Laravel · MVC · Eloquent · Auth · API · Cache/Queue · Deploy]
]

#v(0.4em)

= Peta request Laravel

#block(fill: rgb("#f7f9fc"), stroke: 0.5pt + rgb("#d0d7de"), inset: 10pt, radius: 2pt, width: 100%)[
  #text(size: 9.5pt)[*Request* → *Router* → *Middleware* → *Controller* → *Model/Eloquent* → *View/JSON* → *Response*]
  #v(0.3em)
  #text(size: 8.5pt, fill: rgb("#555"))[
    Debug Laravel dimulai dari urutan ini. Jika route tidak ketemu, jangan langsung curigai database.
  ]
]

= 1. Routing dan controller

```php
Route::get('/posts', [PostController::class, 'index']);
Route::post('/posts', [PostController::class, 'store']);
Route::resource('posts', PostController::class);
```

*Route model binding:* `show(Post $post)` otomatis mencari berdasarkan ID dan mengembalikan 404 jika tidak ada.

*Controller:* tipis. Validasi request, panggil service/model, kembalikan view/JSON. Jangan menaruh query kompleks di controller.

#warn[Route `resource` membuat beberapa route sekaligus; cek `php artisan route:list` sebelum debug.]

= 2. Blade dan view

- Layout + section + yield.
- Component untuk potongan UI berulang.
- `{{ }}` meng-escape output; `{!! !!}` raw HTML hanya untuk konten tepercaya.
- Gunakan `@csrf` pada form POST/PUT/DELETE.
- Method spoofing: `@method('PUT')` untuk form HTML.

#danger[`{!! !!}` pada input pengguna adalah jalur XSS.]

= 3. Model dan Eloquent

```php
class Post extends Model {
    protected $fillable = ['title', 'body', 'user_id'];
    public function user() { return $this->belongsTo(User::class); }
    public function comments() { return $this->hasMany(Comment::class); }
}
```

#table(
  columns: (auto, 1fr),
  [belongsTo], [Post milik User],
  [hasMany], [User punya banyak Post],
  [belongsToMany], [Post-Tag],
  [hasOne], [User punya satu Profile],
)

*N+1:* ambil relasi dengan `with('user')`, bukan query di dalam loop.

#warn[Mass assignment: gunakan `$fillable` atau `$guarded`, jangan `Model::create($request->all())` tanpa validasi.]

= 4. Validasi dan CRUD

```php
$data = $request->validate([
  'title' => ['required', 'string', 'max:200'],
  'body' => ['required', 'string'],
]);
Post::create($data);
```

*Pola CRUD:* index → create → store → show → edit → update → destroy.

- Store/update: validasi, simpan, redirect dengan flash message.
- Destroy: cek otorisasi, hapus, redirect.
- Gunakan Form Request untuk aturan kompleks.

= 5. Auth dan middleware

- `Auth::routes()` atau route manual.
- Middleware `auth` melindungi halaman.
- Middleware role/RBAC untuk otorisasi.
- Policy/Gate untuk aturan per resource.
- Jangan hanya menyembunyikan tombol; server tetap harus menolak.

#danger[IDOR: cek kepemilikan resource, bukan hanya login.]

= 6. File upload dan storage

```php
$path = $request->file('photo')->store('photos', 'public');
```

- Validasi tipe dan ukuran.
- Simpan nama acak, bukan nama asli.
- Jangan izinkan eksekusi file upload.
- Tautkan storage: `php artisan storage:link`.
- Hapus file lama saat update jika tidak dipakai.

= 7. Search, filter, sorting

```php
$query = Post::query();
$query->when($request->q, fn ($q, $term) =>
  $q->where('title', 'like', "%{$term}%"));
$posts = $query->orderBy('created_at', 'desc')->paginate(10);
```

- Validasi parameter sort/filter dengan allowlist.
- Pagination menjaga ukuran response.
- Index database untuk kolom yang sering difilter.

#warn[Jangan menyusun SQL mentah dari input pengguna; gunakan binding/query builder.]

= 8. REST API dan rate limit

*Status:* 200 sukses; 201 created; 204 no content; 400 bad request; 401 unauthenticated; 403 forbidden; 404 not found; 409 conflict; 422 validation; 429 too many requests.

*API Resource:* jangan mengembalikan model mentah; pilih field yang aman.

*Rate limit:* `throttle:api` atau limiter per user/IP. Kembalikan `Retry-After`.

#danger[API tanpa otorisasi resource = IDOR. Token valid bukan berarti boleh mengakses semua data.]

= 9. Cache dan queue

*Cache:* kurangi query/mahal. Kunci cache harus spesifik; invalidasi setelah write.

*Queue:* pekerjaan lambat (email, export, notifikasi) dipindah ke worker.

```php
dispatch(new SendInvoiceEmail($order));
```

#warn[Queue tanpa idempotensi bisa mengirim email dua kali saat retry.]

= 10. Deployment checklist

- `.env` production benar; `APP_DEBUG=false`.
- `php artisan config:cache`, `route:cache`, `view:cache`.
- Migrasi aman dan backup.
- Storage permission dan symlink.
- Queue worker dan scheduler berjalan.
- HTTPS, secure cookie, trusted proxy.
- Log dan monitoring aktif.
- Rollback plan.

#danger[Jangan menjalankan `migrate:fresh` di produksi.]

= 11. Checklist proyek akhir

- Request lifecycle bisa dijelaskan.
- Route, controller, model, view konsisten.
- Validasi dan otorisasi ada di server.
- Relasi Eloquent tidak menimbulkan N+1.
- API mengembalikan status dan error yang benar.
- Rate limit dan autentikasi diuji.
- Cache/queue punya strategi invalidasi/idempotensi.
- Deployment punya rollback dan monitoring.
- Laporan menyebut bukti verifikasi, bukan hanya screenshot.

= 12. Jebakan

#danger[Controller gemuk dan model tanpa relasi.]
#danger[`$request->all()` tanpa validasi.]
#danger[IDOR dan tombol yang disembunyikan.]
#danger[N+1 query di loop.]
#danger[Queue tanpa retry/idempotensi.]
#danger[Migrasi destruktif di produksi.]

= 13. Sumber

- Modul PPWL: instalasi Laravel, routing/Blade, controller/model, CRUD, Eloquent, seeder/pagination, auth, upload, search/filter, REST API, cache/queue, deployment.
- Dokumentasi Laravel.
- Catatan praktikum dan laporan PPWL.
