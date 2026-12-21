#!/usr/bin/env bash
set -euo pipefail

echo "🚀 Fastfetch yapılandırması başlatılıyor..."

# 1. Fastfetch yapılandırmasını ayarla
FASTFETCH_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/fastfetch"
mkdir -p "$FASTFETCH_DIR"

if [[ -f /usr/share/fastfetch/presets/examples/18.jsonc ]]; then
    PRESET="/usr/share/fastfetch/presets/examples/18.jsonc"
elif [[ -f /usr/share/fastfetch/presets/18.jsonc ]]; then
    PRESET="/usr/share/fastfetch/presets/18.jsonc"
else
    echo "❌ Fastfetch 18.jsonc şablonu bulunamadı."
    exit 1
fi

cp "$PRESET" "$FASTFETCH_DIR/config.jsonc"
echo "✅ Fastfetch tasarımı 18.jsonc olarak ayarlandı."

# 2. Fish açılışındaki otomatik Fastfetch'i devre dışı bırak
FISH_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/fish"
FISH_CONFIG="$FISH_DIR/config.fish"
START_MARKER="# >>> cachyfetchfix: disable automatic fastfetch >>>"
END_MARKER="# <<< cachyfetchfix >>>"

if ! command -v fish >/dev/null 2>&1; then
    echo "⚠️ Fish bulunamadı; otomatik başlatma ayarı atlandı."
else
    mkdir -p "$FISH_DIR"
    touch "$FISH_CONFIG"

    if ! grep -Fq "$START_MARKER" "$FISH_CONFIG"; then
        TMP_CONFIG="$(mktemp "$FISH_DIR/config.fish.XXXXXX")"
        trap 'rm -f "$TMP_CONFIG"' EXIT

        cat "$FISH_CONFIG" > "$TMP_CONFIG"
        cat >> "$TMP_CONFIG" <<'FISH_BLOCK'

# >>> cachyfetchfix: disable automatic fastfetch >>>
# Override CachyOS fish_greeting without editing system files.
function fish_greeting
end
# <<< cachyfetchfix >>>
FISH_BLOCK

        if ! fish -n "$TMP_CONFIG"; then
            echo "❌ Fish yapılandırması doğrulanamadı; mevcut dosya değiştirilmedi."
            exit 1
        fi

        if [[ -f "$FISH_CONFIG" && ! -f "$FISH_CONFIG.cachyfetchfix.bak" ]]; then
            cp -p "$FISH_CONFIG" "$FISH_CONFIG.cachyfetchfix.bak"
        fi

        mv "$TMP_CONFIG" "$FISH_CONFIG"
        trap - EXIT
        echo "✅ Fish açılışındaki otomatik Fastfetch devre dışı bırakıldı."
    else
        echo "ℹ️ Otomatik Fastfetch engeli zaten yapılandırılmış."
    fi
fi

echo "🎉 Tamamlandı! Terminal açılışında Fastfetch çalışmayacak; elle 'fastfetch' komutunu kullanabilirsiniz."
