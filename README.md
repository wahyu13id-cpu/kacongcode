# KacongCode

KacongCode adalah aplikasi **AI coding** untuk **Linux** dan **Windows** yang
berjalan langsung di komputer kamu. Kamu bisa mengobrol dengan model AI untuk
menulis, membaca, dan mengubah kode di project kamu, menjalankan perintah,
mengelola file, dan memakai tool — semuanya dari satu aplikasi.

KacongCode dibangun di atas [OpenCode](https://github.com/anomalyco/opencode)
dan tetap memakai engine, tool, plugin, serta runtime agent yang sama. Yang
berbeda adalah tampilan, nama, installer, dan sejumlah fitur tambahan yang
membuatnya lebih bebas dipakai.

File dan prompt tetap ada di mesin kamu. Data hanya keluar saat kamu memang
mengirim request ke provider AI pilihanmu.

---

## Apa yang bisa kamu lakukan?

- **Ngobrol dengan AI soal kode** — tanya, minta perbaikan, minta refactor, atau
  suruh AI membaca seluruh project.
- **Biarkan AI mengerjakan tugas** — AI bisa membaca file, menulis file,
  menjalankan perintah, dan memakai tool yang tersedia di project.
- **Pakai model apa saja** — provider cloud favoritmu, atau model lokal yang
  berjalan di komputer sendiri.
- **Kelola banyak sesi dan project** — setiap pekerjaan punya sesi sendiri yang
  bisa dilanjutkan kapan saja.
- **Pantau pemakaian** — lihat estimasi token dan biaya, lalu reset kalau mau
  mulai dari nol.

---

## Fitur

### Unlimited free AI coding
Tidak ada edisi berbayar, tidak ada activation key, dan tidak ada batas jumlah
pesan dari sisi aplikasi. Kamu bebas memakai KacongCode selama yang kamu mau.
Cukup hubungkan provider AI milikmu sendiri, atau jalankan model lokal, dan
mulai coding.

### Auto JB
Satu toggle di **Settings** yang menerapkan satu set instruksi (instruction set)
ke **setiap** request model. Saat aktif, instruksi ini menggantikan `AGENTS.md`
workspace, jadi kamu tidak perlu menaruh file konfigurasi di tiap project.
Instruction set-nya bisa kamu pilih dari preset yang tersedia atau tulis
sendiri. Cocok kalau kamu ingin perilaku model yang konsisten di semua project.

### Full OpenCode experience
Semua yang kamu kenal dari OpenCode tetap ada: session, tool, plugin, project,
dan local agent runtime. Bedanya, semuanya dibungkus dengan antarmuka
**KacongCode** (KacongCode interface) yang lebih rapi dan mudah dipakai.

### Windows desktop app
Tersedia aplikasi desktop Windows berupa **installer normal** — tinggal
next-next-finish. Installer membuat shortcut **Start Menu** (dan opsional
desktop), plus **updater di dalam aplikasi** supaya kamu selalu dapat versi
terbaru tanpa download ulang manual.

### Fresh reset
Satu tombol untuk memulai dari kondisi bersih. Fresh reset akan:

- membackup session lokal kamu,
- menghapus data usage lokal,
- merotasi identitas client lokal, dan
- merotasi network egress jika kamu sudah mengonfigurasinya.

Berguna kalau kamu ingin memulai ulang tanpa kehilangan data penting.

### Network options
KacongCode mendukung routing **Tor** dan **SOCKS5** secara opsional untuk
request yang mendukung. Kamu bisa memilih jalur koneksi lewat Settings atau
environment variable. Fitur ini opsional — kalau tidak dipakai, koneksi berjalan
langsung seperti biasa.

### Usage dashboard
Lihat estimasi **token** dan **biaya** pemakaian langsung dari aplikasi, lalu
reset counter kapan pun kamu ingin mulai dari angka nol. Semua data usage
disimpan lokal.

---

## Kebutuhan sistem

| Platform | Kebutuhan |
| --- | --- |
| Windows | Windows 10/11, 64-bit |
| Linux | Distribusi Linux 64-bit (x64 atau arm64) |
| Jaringan | Koneksi internet untuk provider cloud (tidak perlu untuk model lokal) |
| Provider | Akun provider AI pilihanmu, atau model lokal (mis. Ollama) |

---

## Instalasi

Semua file instalasi tersedia di halaman **Releases**:
<https://github.com/wahyu13id-cpu/kacongcode/releases>

### Windows — pakai installer (disarankan)

1. Buka halaman **Releases** repositori ini.
2. Unduh file installer terbaru, `kacongcode-windows-x64.exe`.
3. Jalankan installer, lalu ikuti wizard sampai selesai.
4. Setelah selesai, buka **KacongCode** dari **Start Menu**.

Installer juga membuat shortcut **KacongCode CLI** untuk membuka command line
KacongCode, dan **Uninstall KacongCode** untuk menghapus aplikasi.

### Windows — pakai binary CLI (portable)

Kalau kamu hanya butuh versi command line:

1. Unduh `kacongcode.exe` dari halaman **Releases** pada release terbaru.
2. Simpan di folder pilihanmu, misalnya `C:\Tools\KacongCode\`.
3. Tambahkan folder itu ke **PATH**, atau jalankan langsung dengan path lengkap.
4. Buka PowerShell dan cek:

   ```powershell
   kacongcode --version
   ```

### Linux — pakai binary CLI

1. Unduh `kacongcode-linux-x64` dari halaman **Releases**.
2. Beri izin eksekusi dan pindahkan ke folder yang ada di `PATH`:

   ```bash
   chmod +x kacongcode-linux-x64
   sudo mv kacongcode-linux-x64 /usr/local/bin/kacongcode
   ```
3. Cek instalasi:

   ```bash
   kacongcode --version
   ```

---

## Menjalankan pertama kali

Buka terminal (atau **KacongCode CLI** di Windows), lalu jalankan:

```bash
kacongcode
```

KacongCode akan terbuka dalam mode antarmuka terminal (TUI). Dari sini kamu
bisa langsung mulai sesi baru di folder tempat kamu menjalankannya.

Untuk membuka project tertentu:

```bash
kacongcode /path/ke/project
```

Di Windows:

```powershell
kacongcode C:\path\ke\project
```

### Menghubungkan provider AI

Sebelum bisa mengobrol, hubungkan provider AI yang kamu punya:

```bash
kacongcode auth login
```

Perintah ini menampilkan daftar provider. Pilih satu, ikuti instruksi login
(misalnya membuka browser atau memasukkan API key), lalu selesai.

Untuk melihat provider dan akun yang sudah terhubung:

```bash
kacongcode auth list
```

Untuk keluar dari akun:

```bash
kacongcode auth logout
```

Kalau kamu memakai **model lokal**, jalankan dulu server modelnya (misalnya
Ollama), lalu tambahkan sebagai provider saat menjalankan KacongCode. Model lokal
tidak butuh akun cloud.

### Memilih model

Saat berada di sesi, buka pemilih model di antarmuka untuk mengganti model.
Dari command line kamu juga bisa menentukan model saat menjalankan perintah:

```bash
kacongcode run --model provider/model "jelaskan project ini"
```

Lihat semua model yang tersedia:

```bash
kacongcode models
```

---

## Cara menggunakan

### Mulai sesi

Jalankan `kacongcode` di folder project. Ketik pertanyaan atau instruksi di
kotak input, misalnya:

- "Jelaskan struktur project ini."
- "Perbaiki error di file `src/app.ts`."
- "Tambahkan unit test untuk fungsi `parseConfig`."

AI akan membaca file, menampilkan perubahan, dan meminta izin sebelum
menjalankan aksi yang mengubah sesuatu.

### Lanjutkan sesi sebelumnya

```bash
kacongcode --continue            # lanjutkan sesi terakhir
kacongcode --session <id>        # lanjutkan sesi tertentu
```

### Kirim satu perintah langsung (tanpa TUI)

```bash
kacongcode run "ringkas isi README project ini"
```

### Kelola sesi

```bash
kacongcode session list          # daftar sesi
kacongcode session export <id>   # ekspor sesi ke JSON
kacongcode session import file.json
kacongcode session delete <id>
```

### Memeriksa pemakaian

```bash
kacongcode usage                 # limit, waktu reset, aktivitas lokal
kacongcode usage --json          # keluaran JSON
kacongcode stats                 # statistik pemakaian
```

### Reset data lokal

```bash
kacongcode reset                 # reset ringan: counter usage saja
kacongcode reset --deep          # reset penuh: session + rotasi fingerprint
kacongcode reset --nuke-credentials  # reset penuh + hapus kredensial provider
```

> `--deep` dan `--nuke-credentials` bersifat destruktif. Baca dulu ringkasan yang
> ditampilkan sebelum konfirmasi.

### Cek kesehatan instalasi

```bash
kacongcode doctor
```

Perintah ini memeriksa server, folder data, dan dependency opsional, lalu
menampilkan apa yang perlu diperbaiki.

### Menjalankan sebagai server lokal

```bash
kacongcode serve
```

Berguna kalau kamu ingin menghubungkan client lain (browser atau aplikasi
desktop) ke engine KacongCode yang sama.

---

## Pengaturan

Beberapa perilaku bisa diatur lewat environment variable:

| Variabel | Fungsi |
| --- | --- |
| `KACONGCODE_EGRESS` | pilih jalur koneksi: `direct`, `warp`, atau `tor` |
| `KACONGCODE_FORCE_TOR` | paksa semua request lewat Tor |
| `KACONGCODE_AUTO_ROTATE` | rotasi egress otomatis |
| `KACONGCODE_FREE_FALLBACK` | fallback ke provider gratis |
| `KACONGCODE_CURL_IMPERSONATE` | path ke binary curl-impersonate |
| `KACONGCODE_TOR_BIN` | path ke binary Tor |

Lihat pengaturan yang sedang aktif, termasuk path data dan environment:

```bash
kacongcode settings
kacongcode settings --json
```

### Auto JB

Buka **Settings** di antarmuka, aktifkan **Auto JB**, lalu pilih preset yang
kamu inginkan. Setelah aktif, instruction set diterapkan ke setiap request
model, menggantikan `AGENTS.md` workspace. Matikan lagi kapan pun kamu ingin
kembali memakai `AGENTS.md` per project.

### Opsi jaringan (Tor / SOCKS5)

Pilih jalur koneksi lewat **Settings → Network**, atau set
`KACONGCODE_EGRESS=tor` / `KACONGCODE_FORCE_TOR=1` sebelum menjalankan
KacongCode. Pastikan binary Tor tersedia (atau tunjuk lewat `KACONGCODE_TOR_BIN`)
jika kamu memilih Tor. Untuk SOCKS5, arahkan proxy lewat environment proxy
standar atau pengaturan network yang tersedia di aplikasi.

---

## Windows desktop app

Setelah instalasi lewat installer:

- **Start Menu → KacongCode** membuka aplikasi desktop.
- **Start Menu → KacongCode CLI** membuka command line.
- **Start Menu → Uninstall KacongCode** menghapus aplikasi.

Aplikasi desktop punya **updater bawaan**. Saat ada versi baru, KacongCode akan
memberi tahu dan kamu bisa memperbarui langsung dari dalam aplikasi tanpa
download ulang manual.

---

## Pertanyaan umum

**Apakah KacongCode berbayar?**
Tidak. Tidak ada edisi berbayar, activation key, atau batas pesan dari sisi
aplikasi. Kamu hanya perlu provider AI milikmu sendiri atau model lokal.

**Apakah data saya dikirim ke suatu tempat?**
Data tetap di komputer kamu. Hanya request yang kamu kirim ke provider AI
pilihanmu yang keluar dari mesin.

**Apakah saya wajib punya API key?**
Untuk provider cloud, ya — pakai akun/API key milikmu. Untuk model lokal, tidak
perlu akun cloud.

**Di mana data disimpan?**
Di folder data lokal KacongCode. Jalankan `kacongcode settings` untuk melihat
path persisnya di mesinmu.

**Bagaimana cara kembali ke kondisi bersih?**
Pakai **Fresh reset** di aplikasi, atau `kacongcode reset --deep` dari command
line. Session lama dibackup lebih dulu sebelum dihapus.

**Bagaimana cara update?**
Di Windows, pakai updater bawaan aplikasi. Untuk binary CLI, unduh versi terbaru
dari halaman **Releases** lalu ganti binary lama.

---

## Lisensi

MIT. Lihat [LICENSE](LICENSE).

KacongCode berdiri sendiri dan tidak berafiliasi dengan OpenCode atau provider
AI mana pun. Kode upstream tetap milik kontributor aslinya.
