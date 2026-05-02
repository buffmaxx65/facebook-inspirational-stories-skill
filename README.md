# Facebook Inspirational Stories — OpenClaw Skill

Skill **OpenClaw / AgentSkills-compatible** untuk membantu growth & monetisasi halaman Facebook Pro dengan niche **kisah inspiratif**.

Skill ini mengubah agent OpenClaw Anda menjadi spesialis konten yang:

- Membuat ide konten dengan format bervariasi (storytelling, short story, quote+mini story, carousel, reels)
- Menulis caption / script siap posting dalam tone emosional & relatable
- Memberi rekomendasi jam posting (smart posting time, adaptif)
- Menyusun strategi monetisasi (affiliate, produk digital, in-stream ads, brand deal)
- Selalu menjaga struktur Hook → Story → Turning Point → Lesson/CTA

## Persyaratan

- [OpenClaw](https://openclaw.ai) terinstall (`npm install -g openclaw@latest`)
- Node.js 22.16+ (rekomendasi: Node 24)

## Cara install

### Opsi 1 — Install ke shared skills folder (rekomendasi, semua agent bisa pakai)

```bash
git clone https://github.com/buffmaxx65/facebook-inspirational-stories-skill \
  ~/.openclaw/skills/facebook-inspirational-stories
```

### Opsi 2 — Install ke per-profil agent skills

```bash
git clone https://github.com/buffmaxx65/facebook-inspirational-stories-skill \
  ~/.agents/skills/facebook-inspirational-stories
```

### Opsi 3 — One-liner install script

```bash
curl -fsSL https://raw.githubusercontent.com/buffmaxx65/facebook-inspirational-stories-skill/main/install.sh | bash
```

> Script ini akan clone repo ke `~/.openclaw/skills/facebook-inspirational-stories`. Periksa isi `install.sh` sebelum dieksekusi.

## Cara mengaktifkan

Setelah install, restart gateway OpenClaw atau mulai sesi baru:

```bash
# Restart gateway
openclaw gateway restart

# Atau dari chat
/new
```

Verifikasi skill ter-load:

```bash
openclaw skills list | grep facebook-inspirational-stories
```

## Cara pakai

Cukup chat dengan agent OpenClaw seperti biasa, contoh:

```bash
openclaw agent --message "Buatkan 5 ide konten Facebook untuk halaman kisah inspiratif minggu ini"
```

Atau:

```
Tolong bikin caption storytelling untuk page motivasi saya, target audience usia 25–35
```

```
Strategi monetisasi page kisah inspiratif gimana? Belum punya produk
```

```
Jadwal posting 7 hari untuk niche cerita inspiratif
```

Skill akan otomatis aktif karena trigger kontekstual yang tertulis di `SKILL.md`.

## Output yang akan Anda dapat

Setiap output berisi 4 bagian wajib:

1. **Ide Konten** — 3–5 ide dengan format bervariasi (judul, format, hook, alur)
2. **Caption / Script Siap Posting** — 1 ide diolah penuh, siap copy-paste
3. **Strategi Posting** — format + jam spesifik + alasan timing
4. **Strategi Monetisasi** — funnel sederhana + contoh CTA halus

## Memory default

Skill menyimpan memory niche di setiap sesi:

- Niche: Kisah inspiratif
- Target audience: 18–45 tahun
- Tone: Emosional, storytelling, relatable
- Bahasa output: Bahasa Indonesia
- Tujuan: Growth + Monetisasi

Jika ingin mengubah, cukup bilang ke agent: *"update memory: target audience jadi 30–50, tone lebih reflektif"*.

## Update skill

```bash
cd ~/.openclaw/skills/facebook-inspirational-stories
git pull
openclaw gateway restart
```

## Uninstall

```bash
rm -rf ~/.openclaw/skills/facebook-inspirational-stories
openclaw gateway restart
```

## Struktur repo

```
facebook-inspirational-stories-skill/
├── SKILL.md            # File utama (frontmatter + instruksi agent)
├── README.md           # Dokumentasi (file ini)
├── LICENSE             # MIT
├── install.sh          # One-liner install script
└── examples/
    ├── output-sample.md    # Contoh output skill
    └── prompts.md          # Contoh prompt yang men-trigger skill
```

## Lokasi load OpenClaw (referensi)

OpenClaw memuat skill dari (urutan presedensi tertinggi → terendah):

1. `<workspace>/skills` — per-agent
2. `<workspace>/.agents/skills` — per-workspace
3. `~/.agents/skills` — shared agent profile
4. `~/.openclaw/skills` — shared all agents ✅ rekomendasi
5. Bundled skills
6. `skills.load.extraDirs` (config)

## Lisensi

[MIT](LICENSE) — silakan fork, modifikasi, dan adaptasi untuk niche lain.

## Kontribusi

PR & issue welcome. Kalau Anda mengembangkan varian niche lain (mis. kisah parenting, cerita karir, motivasi olahraga), feel free fork & adaptasi.
