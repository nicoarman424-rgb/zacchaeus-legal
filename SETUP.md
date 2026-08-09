# Setup GitHub Pages untuk Zacchaeus Legal

## Langkah 1: Login GitHub CLI

Buka terminal dan jalankan:

```bash
gh auth login
```

Ikuti petunjuk di layar:
- Pilih `GitHub.com`
- Pilih `HTTPS`
- Pilih `Login with a web browser`
- Copy kode yang muncul
- Buka link yang diberikan di browser
- Paste kode di browser
- Klik `Authorize github`

## Langkah 2: Buat Repository

```bash
# Buat folder baru untuk legal pages
mkdir zacchaeus-legal
cd zacchaeus-legal

# Inisialisasi git
git init

# Copy files dari project Zacchaeus
cp -r /Users/macbook/OPENCODE/CLIPPER/legal/* .

# Buat repository di GitHub
gh repo create zacchaeus-legal --public --source=. --push
```

## Langkah 3: Aktifkan GitHub Pages

1. Buka browser ke: `https://github.com/nicoarman424-rgb/zacchaeus-legal`
2. Klik tab `Settings`
3. Scroll ke bagian `GitHub Pages`
4. Di bagian `Source`, pilih:
   - Branch: `main`
   - Folder: `/ (root)`
5. Klik `Save`
6. Tunggu beberapa menit untuk deployment

## Langkah 4: Verifikasi URLs

Setelah deployment selesai, cek URLs berikut:

- **Landing Page**: https://nicoarman424-rgb.github.io/zacchaeus-legal/
- **Terms of Service**: https://nicoarman424-rgb.github.io/zacchaeus-legal/index.html
- **Privacy Policy**: https://nicoarman424-rgb.github.io/zacchaeus-legal/privacy.html

## Langkah 5: Daftar TikTok Developer

Buka: https://developers.tiktok.com/

Isi form dengan:
- **Terms of Service URL**: https://nicoarman424-rgb.github.io/zacchaeus-legal/
- **Privacy Policy URL**: https://nicoarman424-rgb.github.io/zacchaeus-legal/privacy.html
- **Web/Desktop URL**: https://nicoarman424-rgb.github.io/zacchaeus-legal/
- **Platforms**: ✅ Desktop

## Troubleshooting

### Jika URLs tidak bisa diakses:
1. Pastikan GitHub Pages sudah aktif di Settings
2. Tunggu 5-10 menit untuk deployment pertama
3. Cek status deployment di tab `Actions` repository

### Jika ada error 404:
1. Pastikan file `index.html` ada di root folder
2. Pastikan branch `main` sudah dipilih di GitHub Pages settings

### Jika perlu update:
```bash
cd zacchaeus-legal
git add .
git commit -m "Update legal pages"
git push
```
