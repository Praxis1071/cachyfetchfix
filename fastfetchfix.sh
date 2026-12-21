#!/bin/bash

echo "🚀 Fastfetch yapılandırması başlatılıyor..."

# 1. Yapılandırma dizinini oluştur
# Eğer dizin yoksa oluşturur, varsa hata vermez
mkdir -p ~/.config/fastfetch
echo "✅ Yapılandırma klasörü kontrol edildi."

# 2. 18.jsonc şablonunu varsayılan config.jsonc olarak kopyala
# Önce examples dizinine bakar, bulamazsa doğrudan presets dizininden kopyalar
cp /usr/share/fastfetch/presets/examples/18.jsonc ~/.config/fastfetch/config.jsonc 2>/dev/null || cp /usr/share/fastfetch/presets/18.jsonc ~/.config/fastfetch/config.jsonc
echo "✅ İstenilen tasarım şablonu (18.jsonc) varsayılan olarak ayarlandı."

# 3. Terminal açılışında otomatik çalışmasını engelle
FISH_GREETING="$HOME/.config/fish/functions/fish_greeting.fish"

if [ -f "$FISH_GREETING" ]; then
    # Dosya içinde "fastfetch" geçen satırların başına "#" ekleyerek etkisiz hale getirir (yorum satırı yapar)
    sed -i 's/.*fastfetch.*/# &/' "$FISH_GREETING"
    echo "✅ Terminal açılışında Fastfetch'in otomatik çalışması başarıyla engellendi."
else
    echo "⚠️  fish_greeting.fish dosyası bulunamadı. Zaten çalışmıyor olabilir."
fi

echo "🎉 İşlem tamam! Artık terminali açtığınızda Fastfetch görünmeyecek, ancak 'fastfetch' yazdığınızda yeni tasarımınızla karşılaşacaksınız."
