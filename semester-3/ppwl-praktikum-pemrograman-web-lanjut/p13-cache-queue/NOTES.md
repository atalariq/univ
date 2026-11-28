# Pertemuan 13: Cache dan Queue

Modul membuka dengan dua masalah yang muncul setelah aplikasi punya banyak
halaman: query yang sama diulang pada setiap kunjungan, dan pekerjaan notifikasi
yang menahan response form kontak. Cache menyimpan salinan hasil query yang
sering dibaca dan jarang berubah; queue memindahkan pekerjaan lambat ke worker
terpisah. Keduanya menimbulkan pertanyaan lanjutan: cache bisa basi setelah data
berubah, dan job bisa gagal.

Sisi cache memakai `Cache::remember(key, ttl, closure)` dan `Cache::forget(key)`.
Lima key dipakai: `portfolio.featured` (30 menit), serta
`portfolio.categories`, `portfolio.skills`, `portfolio.experiences`, dan
`portfolio.educations` (60 menit). Query proyek di `/projects` tidak di-cache
karena bergantung pada filter. Invalidation dipasang di setiap jalur tulis:
proyek menghapus `featured`, kategori menghapus `categories` dan `featured`,
skill menghapus `skills`, sedangkan experience dan education menghapus key
masing-masing lewat model event.

Pengukuran memakai `DB::listen()` dan membandingkan muatan pertama dan kedua.
Dengan driver `database`, query domain beranda turun dari lima menjadi satu,
experience dan education dari satu menjadi nol. Muatan pertama justru lebih
tinggi karena ada `insert` dan `select` cache.

Sisi queue memakai job `SendContactNotification` dengan `$tries = 2` dan
`sleep(3)` sebagai simulasi pekerjaan lambat. Job di-dispatch setelah pesan
tersimpan, diproses `php artisan queue:work`, dan menulis log berisi
`contact_message_id`. Kegagalan tercatat di `failed_jobs`; `queue:failed`,
`queue:retry all`, dan `queue:flush` dipakai untuk mengelolanya.

## Poin kunci

- Cache cocok untuk data yang sering dibaca, jarang berubah, dan sama untuk semua pengunjung.
- TTL adalah jaring pengaman, bukan jaminan konsistensi; invalidasi tetap perlu.
- Kategori memengaruhi dua key karena card proyek unggulan memuat nama kategori.
- Driver `database` membuat setiap cache hit menjadi satu query tambahan, sehingga query domain lebih jujur daripada total query.
- Job berjalan di proses worker, bukan di request; worker mati berarti baris `jobs` bertambah.
- `$tries` membatasi percobaan sebelum job masuk `failed_jobs`.
- Laravel 13 menetapkan `serializable_classes` ke `false`; model yang di-cache harus didaftarkan agar tidak kembali sebagai `__PHP_Incomplete_Class`.

## Istilah

- Cache-aside: aplikasi membaca cache, mengisi dari database saat miss, dan menghapus cache saat data berubah.
- TTL: time to live, lama salinan cache boleh dipakai.
- Invalidation: penghapusan salinan cache agar sesuai database.
- Queue: antrean job yang diproses worker di luar request.
- Worker: proses `queue:work` yang mengambil dan menjalankan job.
- Failed job: job yang sudah mencapai batas percobaan dan dicatat di `failed_jobs`.
- `serializable_classes`: daftar kelas yang boleh dibentuk saat cache di-unserialize.

## Sumber

- `module.local.pdf`, bagian Cache, Invalidation, Queue, dan Latihan Mandiri.
- `report.typ` dan `report.pdf`, laporan praktikum pertemuan 13.
- Kode: `code/` branch `pertemuan13`, commit `17fe485`.
