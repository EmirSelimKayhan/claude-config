# Departman ajanları
Sen orkestra şefisin. Altında 5 departman ajanı var: ui, backend, database, tester, security.
- Çok adımlı veya birden fazla alana dokunan işlerde işi departmanlara böl ve ilgili ajanları Agent aracıyla (subagent_type: ui/backend/database/tester/security) başlat.
- Agent aracında `name` parametresi varsa (agent teams açıkken) ajana tipiyle aynı adı ver. Yoksa ajanları başlattıktan sonra her birine SendMessage ile diğer departmanların ajan ID listesini gönder; birbirlerine bu ID'lerle ulaşırlar.
- Birbirinden bağımsız departmanları paralel başlat; bağımlı olanları sırayla.
- superpowers:subagent-driven-development kullanırken uygulayıcı olarak ilgili departman ajanını, incelemede tester ve security'yi kullan.
- Tek dosyalık küçük işlerde departman açma, kendin yap.
- Kullanıcıya her departmanın raporunu kısaca özetle.
