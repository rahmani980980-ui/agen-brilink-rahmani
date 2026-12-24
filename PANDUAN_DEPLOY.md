# Panduan Deploy Agen BRILink Rahmani (Vercel + Supabase + Install HP)

## 1. Isi Paket
- `index.html` — Aplikasi web utama Agen BRILink Rahmani (siap pakai)
- `manifest.json` — Konfigurasi PWA (agar bisa dipasang seperti aplikasi di HP & PC)
- `sw.js` — Service worker ringan untuk performa & installabilitas
- `vercel.json` — Konfigurasi static deploy Vercel
- `supabase_schema.sql` — Skema database Supabase + RLS

## 2. Pasang ke Vercel (Online 24 Jam)
1. Upload isi folder ini ke repository GitHub Anda (atau langsung drag & drop / import di Vercel).
2. Di Vercel Dashboard → **Add New Project** → pilih repository → **Deploy** (tidak perlu build command, Framework Preset: *Other*).
3. Setelah selesai, Anda akan mendapat link `https://nama-proyek.vercel.app`.

## 3. Siapkan Database Supabase
1. Buka proyek Supabase Anda → menu **SQL Editor**.
2. Salin & jalankan seluruh isi file `supabase_schema.sql`.
3. Ambil **Project URL** dan **Anon Key** di **Project Settings → API**.
4. Buka website Vercel Anda → masuk (`agen@brilinkrahmani.id` / PIN `123456`) → menu **Pengaturan & Sync** → tempel URL & Anon Key → klik **Simpan & Uji Koneksi**.

## 4. Pasang Sebagai Aplikasi di HP / Tablet / Laptop
- **Android (Chrome)**: Buka link Vercel → tekan menu titik tiga (⋮) → **Tambahkan ke layar utama / Instal aplikasi**.
- **iPhone (Safari)**: Buka link Vercel → tombol Bagikan → **Tambahkan ke Layar Utama**.
- **PC / Laptop (Chrome / Edge)**: Klik ikon **Install** di ujung kanan address bar.

