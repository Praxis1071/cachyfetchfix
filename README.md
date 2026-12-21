# CachyFetchFix

CachyOS'ta Fastfetch görünümünü özelleştirir ve Fish terminali açıldığında Fastfetch'in otomatik çalışmasını devre dışı bırakır.

## Kurulum

Depoyu indirin ve scripti çalıştırın:

```bash
chmod +x fastfetchfix.sh
./fastfetchfix.sh
```

## Ne yapar?

- Fastfetch için `18.jsonc` tasarımını etkinleştirir.
- Fish için boş bir `fish_greeting` tanımlayarak otomatik Fastfetch çalışmasını engeller.
- Mevcut Fish yapılandırmasının yedeğini oluşturur.

Fastfetch'i istediğiniz zaman `fastfetch` komutuyla elle çalıştırabilirsiniz.
