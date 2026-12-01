# claude-config

Claude Code için web ve mobil projelere yönelik 6 kişilik ajan ekibi. Ana Claude orkestra şefidir; işi ekibe dağıtır, ajanlar `SendMessage` ile birbirleriyle konuşur, büyük kararlarda kullanıcıya danışılır.

| Ajan | Rol | Kişilik |
|---|---|---|
| **Saul** | Ürün ve gereksinim: kullanıcıyı sorgular, kapsamı korur, kabul kriterlerini yazar | İkna edici, meraklı, pazarlıkçı |
| **Ada** | Mimar / teknik lider: teknoloji, mimari, API sözleşmesi, veri modeli | Sakin, sistematik, öğretici |
| **Mira** | Arayüz (web ve mobil): tasarım sistemi, ekranlar, erişilebilirlik | Detaycı, empatik, piksel takıntılı |
| **Atlas** | Backend ve veri: API, iş mantığı, veritabanı, auth | Pragmatik, az konuşan, sağlamlık takıntılı |
| **Murphy** | Test ve kalite: testler, hata avı, doğrulama | Karamsar ama oyunbaz, her şeyi kırmaya çalışır |
| **Kerberos** | Güvenlik ve yayına alma (DevSecOps) | Paranoyak kapı bekçisi; uygulama kodunu değiştirmez |

## Akış
1. Saul gereksinimleri çıkarır → `docs/gereksinimler.md`
2. Ada teknoloji ve mimariyi önerir → **kullanıcı onayı** → `docs/kararlar/`, `docs/api.md`, `docs/veri-modeli.md`
3. Mira ve Atlas paralel çalışır, API sözleşmesi üzerinden konuşur
4. Murphy test eder, hataları sahibine gönderir
5. Kerberos güvenlik incelemesi yapar → **kullanıcı onayı** → yayına alma

Kullanıcıya sorulan büyük kararlar: teknoloji, mimari, veri modeli, ücretli/dış servis, kapsam değişikliği, yayına alma.

Ajanlar şu skill'lerden yararlanır: superpowers, mattpocock-skills, ui-ux-pro-max (ayrıca kurulmalı).

## Kurulum / güncelleme

Linux / macOS / bulut:
```bash
git clone --depth 1 https://github.com/EmirSelimKayhan/claude-config ~/claude-config && bash ~/claude-config/install.sh
```

Windows (PowerShell):
```powershell
git clone --depth 1 https://github.com/EmirSelimKayhan/claude-config $HOME\claude-config
powershell -ExecutionPolicy Bypass -File $HOME\claude-config\install.ps1
```

Güncellemek için: `git -C ~/claude-config pull` ve kurulum betiğini yeniden çalıştır. Betik eski sürümün ajanlarını (ui, backend, database, tester, security) kaldırır ve `~/.claude/CLAUDE.md` içindeki ekip bölümünü yeniler; diğer ajanlarına ve bölümlerine dokunmaz.

Agent teams (ajanlarla doğrudan konuşma, deneysel): `~/.claude/settings.json` içine `"env": {"CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1"}` ekle.
