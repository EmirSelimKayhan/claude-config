# claude-config

Claude Code için 5 departman ajanı ve orkestra şefi kuralları.

| Ajan | Alan |
|---|---|
| `ui` | Arayüz, bileşen, stil, erişilebilirlik |
| `backend` | API, iş mantığı, servisler |
| `database` | Şema, migration, sorgu |
| `tester` | Test yazma/çalıştırma, doğrulama |
| `security` | Güvenlik incelemesi (kod değiştirmez) |

Ana Claude orkestra şefidir; işleri departmanlara dağıtır, ajanlar `SendMessage` ile birbirleriyle konuşur.

## Kurulum

Linux / macOS / bulut:
```bash
git clone --depth 1 https://github.com/EmirSelimKayhan/claude-config ~/claude-config && bash ~/claude-config/install.sh
```

Windows (PowerShell):
```powershell
git clone --depth 1 https://github.com/EmirSelimKayhan/claude-config $HOME\claude-config; & $HOME\claude-config\install.ps1
```

Güncellemek için repoyu `git pull` ile çekip kurulum betiğini yeniden çalıştır.

Agent teams (ajanlarla doğrudan konuşma, deneysel): `~/.claude/settings.json` içine `"env": {"CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1"}` ekle.
