#!/bin/bash

# Script untuk setup GitHub repository Zacchaeus Legal Pages
# Jalankan script ini setelah login ke GitHub CLI

set -e

echo "🚀 Setup GitHub Repository Zacchaeus Legal Pages"
echo "=================================================="

# Cek apakah sudah login
if ! gh auth status &> /dev/null; then
    echo "❌ Belum login ke GitHub CLI"
    echo "   Jalankan: gh auth login"
    exit 1
fi

echo "✅ Sudah login ke GitHub CLI"

# Masuk ke folder legal
cd /Users/macbook/OPENCODE/CLIPPER/legal

# Buat repository
echo ""
echo "📦 Membuat repository zacchaeus-legal..."
gh repo create zacchaeus-legal --public --source=. --remote=origin --push

echo ""
echo "✅ Repository berhasil dibuat!"
echo ""
echo "🔗 Link repository:"
echo "   https://github.com/nicoarman424-rgb/zacchaeus-legal"
echo ""
echo "📋 Langkah selanjutnya:"
echo "   1. Buka link di atas"
echo "   2. Klik tab 'Settings'"
echo "   3. Scroll ke 'GitHub Pages'"
echo "   4. Pilih branch 'main' dan folder '/ (root)'"
echo "   5. Klik 'Save'"
echo ""
echo "⏳ Tunggu 5-10 menit untuk deployment"
echo ""
echo "🌐 URLs yang akan aktif:"
echo "   • Landing: https://nicoarman424-rgb.github.io/zacchaeus-legal/"
echo "   • ToS: https://nicoarman424-rgb.github.io/zacchaeus-legal/index.html"
echo "   • Privacy: https://nicoarman424-rgb.github.io/zacchaeus-legal/privacy.html"
