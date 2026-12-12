# website-design-rules

Claude Code ve claude.ai için, her web sitesi projesinin başında okunan **tasarım ve geliştirme anayasası**. Konu, proje ya da içerik fark etmez. Amaç: jenerik "yapay zekâ tasarımı" çıkmasını engellemek, doğru skill'lerin kullanılmasını zorunlu kılmak ve eksik bilgiyle ilerlemek yerine soru sormak.

Skill'in adı `baris-website-design` olarak kalır; Claude'un skill klasörü bu adı taşır.

## İçindekiler

| Dosya | Ne işe yarar |
|---|---|
| `SKILL.md` | Claude skill'i olarak kullanılan sürüm (`name` ve `description` başlığıyla). |
| `design.md` | Aynı kuralların düz Markdown sürümü; skill kullanmayan projelerde proje klasörüne konabilir. |
| `scripts/install-missing.sh` | Kuralların gerektirdiği, eksik skill'leri kuran betik. |

## Neler var

- Skill yönlendirme tablosu: hangi iş için hangi skill'in zorunlu olduğu
- Proje öncesi keşif soruları ve 6 renk kombinasyonu protokolü
- Yasaklı AI-jenerik kalıplar ve "AI slop" işaretleri
- Türkçe metin, SEO ve KVKK (çerez bandı dahil) kuralları
- Hareket kataloğu, UX/animasyon ilkeleri, 20 tasarım yasası, 20 pratik ipucu
- Çalışma akışı: site bitince `impeccable` ve `security-audit` incelemesi, bulguların kapatılması
- Teslim öncesi kontrol listesi (Definition of Done)

## Kurulum

**Claude Code (her makinede):**

```bash
git clone https://github.com/barisshn35/website-design-rules.git
mkdir -p ~/.claude/skills/baris-website-design
cp website-design-rules/SKILL.md ~/.claude/skills/baris-website-design/
```

**Eksik skill'leri kurmak için:**

```bash
bash website-design-rules/scripts/install-missing.sh
```

Betik yalnızca başkalarının depolarından skill kurar; onların dosyalarını bu depo dağıtmaz. Çalıştırmadan önce içeriğini oku.

**claude.ai:** `SKILL.md` içeriğini kendi hesabındaki bir skill olarak kaydedebilirsin.

## Not

- Kurallar kişisel tercihlerdir, kendi projene göre düzenle.
- KVKK bölümü genel bir rehberdir, hukuki danışmanlık değildir.
- Ücretli içerikler (ör. ücretli bileşen galerilerinin prompt'ları) bu depoya konmaz. Yalnızca erişim kuralı vardır.

## Kaynaklar ve teşekkürler

Hareket, UX ve tasarım listeleri aşağıdaki içerik üreticilerinin paylaşımlarından ilham alır. Madde başlıkları referanstır, açıklamalar bu depoda yeniden yazılmıştır. Orijinal içerik için sahiplerinin hesaplarına bakın:

- shiv.remastered: 24 hareket/etkileşim maddesi
- bendoescareer: 19 UX ve animasyon ilkesi
- jonahwest.ai: "AI slop" 20 işaret
- charles.unemployed: 20 yüksek zanaat geçişi, 20 tasarım yasası, 20 pratik ipucu

Referans galerileri: navbar.gallery, footer.design, scrolltide.co.

Betikle kurulan skill'ler kendi sahiplerine ve lisanslarına aittir: cloudai-x/threejs-skills, greensock/gsap-skills, mukul975/Privacy-Data-Protection-Skills (turkey-kvkk), cloudflare/security-audit-skill, nextlevelbuilder/ui-ux-pro-max-skill, coreyhaines31/marketingskills, blader/humanizer, content-designer/ux-writing-skill, jezweb/claude-skills, nhatmobile1/claude-skills, meodai/skill.color-expert, rampstackco/claude-skills ve diğerleri.

## Lisans

MIT, bkz. `LICENSE`. Üçüncü taraf skill'ler ve referans siteler kendi lisanslarıyla gelir.
