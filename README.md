# KacongCode

KacongCode adalah aplikasi AI coding open-source untuk **Linux** dan **Windows**,
dibangun di atas [OpenCode](https://github.com/anomalyco/opencode).

Aplikasi berjalan di mesin kamu sendiri. File dan prompt tetap lokal, kecuali
request yang memang kamu kirim ke provider AI pilihanmu.

## Fitur

- **Unlimited free AI coding** — tidak ada edisi berbayar, activation key, atau
  batas pesan dari sisi aplikasi. Hubungkan provider sendiri atau model lokal.
- **Auto JB** — satu toggle di Settings menerapkan instruction set yang bisa
  dikonfigurasi ke setiap request model, menggantikan `AGENTS.md` workspace.
- **Full OpenCode experience** — session, tool, plugin, project, dan local agent
  runtime, dengan antarmuka KacongCode.
- **Windows desktop app** — installer normal, shortcut Start Menu, dan updater
  di dalam aplikasi.
- **Fresh reset** — membackup session lokal, menghapus data usage lokal,
  merotasi identitas client lokal, dan bisa merotasi network egress kalau sudah
  dikonfigurasi.
- **Network options** — routing Tor dan SOCKS5 opsional untuk request yang
  didukung.
- **Usage dashboard** — estimasi token dan biaya lokal, plus reset counter
  kapan pun kamu mau mulai dari nol.

## Isi repositori

```
packages/
  cli/       CLI + TUI KacongCode (binary Linux & Windows)
  app/       UI web/desktop
  desktop/   shell Electron
  core/      engine agent, tool, session
  server/    server HTTP/WebSocket lokal
  tui/       antarmuka terminal
  ui/        komponen design system
script/      skrip rilis, installer, dan build
installer/   Inno Setup installer Windows
shortcuts/   launcher Windows
VERSION      versi rilis KacongCode
```

## Build dari source

### Kebutuhan

- [Bun](https://bun.sh) `1.4.4` (lihat `packageManager` di `package.json`)
- Git, `tar`, dan `zip` untuk packaging
- Linux x64/arm64 atau Windows x64/arm64

### Install dependency

```bash
cd /home/kacongcode
bun install --frozen-lockfile
```

### Build CLI Linux

```bash
OPENCODE_CHANNEL=latest OPENCODE_VERSION=1.0.2 \
  OPENCODE_TARGET=linux-x64 \
  bun run --cwd packages/cli build
```

Hasil:

```
packages/cli/dist/cli-linux-x64/bin/opencode
```

### Build CLI Windows

```bash
OPENCODE_CHANNEL=latest OPENCODE_VERSION=1.0.2 \
  OPENCODE_TARGET=windows-x64 \
  bun run --cwd packages/cli build
```

Hasil:

```
packages/cli/dist/cli-windows-x64/bin/opencode.exe
```

Cross-compile dari Linux ke Windows didukung karena Bun menghasilkan binary
mandiri untuk target `windows-x64`.

### Build dua-duanya sekaligus

```bash
chmod +x scripts/build-cli.sh
./scripts/build-cli.sh linux-x64 windows-x64
```

Binary hasil build disalin ke:

```
releases/kacongcode-linux-x64
releases/kacongcode-windows-x64.exe
```

### Menjalankan

```bash
./releases/kacongcode-linux-x64 --help
./releases/kacongcode-linux-x64 /path/ke/project
```

Di Windows:

```powershell
.\releases\kacongcode-windows-x64.exe --help
.\releases\kacongcode-windows-x64.exe C:\path\ke\project
```

Nama perintah yang tampil di bantuan dan `--version` adalah `kacongcode`,
karena build mengeset `OPENCODE_CLI_NAME="kacongcode"`.

Catatan: identifier internal warisan upstream tetap memakai nama paket
`@opencode/*`, variabel build `OPENCODE_*`, dan folder data `opencode` supaya
plugin, config, dan session yang sudah ada tetap kompatibel. Yang di-rebrand
adalah nama produk, perintah, installer, shortcut, app id desktop, dan prefix
environment milik fork (`KACONGCODE_*`).

### Build desktop

Desktop shell memakai Electron. Build Windows paling mudah dijalankan di
Windows (Electron + Inno Setup 6):

```powershell
bun install --frozen-lockfile
bun run --cwd packages/desktop build
bun run script/stage-installer.ts
```

Build Linux memakai `electron-builder` dari `packages/desktop`:

```bash
bun install --frozen-lockfile
bun run --cwd packages/desktop build
bunx electron-builder --linux AppImage deb --config packages/desktop/electron-builder.yml
```

## Konfigurasi

KacongCode memakai variabel environment yang sama dengan build lama, dengan
prefix `KACONGCODE_`:

| Variabel | Fungsi |
| --- | --- |
| `KACONGCODE_EGRESS` | pilih egress `direct`, `warp`, atau `tor` |
| `KACONGCODE_FORCE_TOR` | paksa lewat Tor |
| `KACONGCODE_AUTO_ROTATE` | rotasi egress otomatis |
| `KACONGCODE_FREE_FALLBACK` | fallback provider gratis |
| `KACONGCODE_CURL_IMPERSONATE` | path binary curl-impersonate |
| `KACONGCODE_TOR_BIN` | path binary Tor |

Semua pengaturan juga tersedia lewat:

```bash
kacongcode settings
```

## Verifikasi build

```bash
# cek arsitektur dan versi
file releases/kacongcode-linux-x64
./releases/kacongcode-linux-x64 --version

# checksum
sha256sum releases/kacongcode-*
```

## Lisensi

MIT. Lihat [LICENSE](LICENSE).

KacongCode berdiri sendiri dan tidak berafiliasi dengan OpenCode atau provider
AI mana pun. Kode upstream tetap milik kontributor aslinya.
