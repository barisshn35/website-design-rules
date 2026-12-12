---
name: "baris-website-design"
description: "Web sitesi yaparken (konu/proje/içerik fark etmeksizin) kullan: tasarım yönü, skill yönlendirmesi, eksik skill kurulumu, 6 renk önerisi, Türkçe metin ve SEO kuralları, yasaklı AI-generic kalıplar, doğrulama."
---

# baris-website-design — Web Sitesi Tasarım ve Geliştirme Anayasası

Bu skill, konu/proje/içerik fark etmeksizin her web sitesi işinin başında okunur ve bağlayıcıdır.
Proje bazlı bir `DESIGN-PROJECT.md` (veya CLAUDE.md) varsa o, buradaki varsayılanların üstündedir.

---

## 0. Altın Kurallar (ihlal edilemez)

1. **Skill kullanmadan başlama.** Her iş, ilgili skill'ler çağrılmadan başlamaz (Bölüm 1). "Basit iş" bahanesi yok. Skill'i okumadan, hatırladığını uygulamak da yok.
2. **Soru sormadan ve detay netleşmeden ilerleme.** Eksik bilgiyle tahmin yürüterek sayfa üretme. Önce Bölüm 2'deki keşif sorularını sor, cevaplar gelmeden tasarım/kod yazma.
3. **AI-generic tasarım yok.** Bölüm 4'teki "yasaklı" listesindeki hiçbir kalıp çıktıda görünmemeli. Çıktı "şablon gibi" hissettiriyorsa baştan düşün.
4. **Kanıtsız "bitti" deme.** Çalıştırıp, açıp, ekran görüntüsü alıp doğrulamadan tamamlandı denmez (Bölüm 7).
5. **Uydurma içerik yok.** Sahte yorum, sahte logo, sahte istatistik, sahte müşteri adı kullanılmaz. İçerik yoksa açıkça işaretlenmiş placeholder konur ve kullanıcıya bildirilir.

---

## 1. Skill Yönlendirmesi (hangi iş → hangi skill)

Skill yoksa/yüklü değilse: sessizce atlama; kullanıcıya "X skill'i bu ortamda yok" de ve devam etmeden önce onay iste.

| Aşama | Skill / Araç | Ne için |
|---|---|---|
| Başlangıç, kapsam | `superpowers:brainstorming` | Yeni sayfa/proje/özellik öncesi amaç ve kapsamı netleştirme |
| Estetik yön | `frontend-design` | Belirgin estetik yön, tipografi, şablon görünümünden kaçınma |
| Estetik cila / eleştiri | `impeccable` | Detay cilası, hiyerarşi, tutarlılık, "bitmiş his" |
| Güvenlik denetimi | `security-audit` (cloudflare) | Site bitince kaynak kod güvenlik incelemesi: XSS, form/API, kimlik doğrulama, gizli anahtar, bağımlılık, başlıklar (Bölüm 7, adım 9) |
| Tasarım sistemi / UX kuralları | `ui-ux-pro-max` | Stil, renk, tipografi eşleşmeleri, UX kuralları, bileşen kalıpları |
| Sayfa metni | `copywriting`, `product-marketing` | İkna edici sayfa metni; marka sesi ve ürün bağlamı (`product-marketing` bağlamı bir kez çıkarır, diğer skill'ler onu okur) |
| Metin cilası | `copy-editing` | Yazılmış metni satır satır düzeltme, sade dile çevirme |
| Landing/hero metni | `landing-page-copy` | Hero, değer önerisi, itiraz karşılama, CTA odaklı tek hedefli sayfalar |
| Arayüz mikro metni | `ux-writing` (+ `design:ux-copy`) | Buton, form, hata, boş durum, onboarding; ses/ton ve erişilebilir metin |
| AI kokusu temizliği | `humanizer` | Her metin teslim edilmeden önce AI kalıplarını temizleme, insan sesi ekleme |
| SEO denetimi | `seo-audit` | Teknik SEO, sayfa içi, başlık/meta, uluslararası SEO denetimi |
| Yapay zekâ aramaları için SEO | `ai-seo` | AI arama motorlarında görünürlük/alıntılanma, içerik biçimi |
| Programatik SEO | `programmatic-seo` | Şablonla ölçeklenen çok sayıda sayfa (yalnızca içerik gerçekten buna uygunsa) |
| Şema işaretleme | `schema` | JSON-LD / structured data |
| Site mimarisi | `site-architecture` | Sayfa hiyerarşisi, navigasyon, URL yapısı, site haritası |
| Bağlantı kurma | `link-building` | Dış bağlantı stratejisi (risk politikası ile) |
| Renk: alana özel, özgün palet | `color-palette-nhat` | Sektöre/kitleye göre seçilmiş paletler, jenerik AI renklerinden kaçınma, kontrast ve palet betikleri |
| Renk: teori ve doğrulama | `color-expert` | OKLCH ile skala, APCA/WCAG doğrulama, uyum ve renk uzayı bilgisi |
| Renk: marka hex'inden sistem | `color-palette-jezweb` | Tek marka rengi varsa 11 tonluk skala, semantik token, dark mode, Tailwind v4 çıktısı |
| Plan | `superpowers:writing-plans` | Çok adımlı işi uygulamadan önce planlama |
| Hata ayıklama | `superpowers:systematic-debugging` | Bozuk layout/JS/build durumunda tahmin yerine sistematik teşhis |
| Doğrulama | `superpowers:verification-before-completion` | Tamamlandı demeden önce kanıt |
| Test | `engineering:testing-strategy` | Responsive, görsel, işlevsel, erişilebilirlik test planı |
| Yayın | `engineering:deploy-checklist` | Yayın öncesi kontrol, rollback planı |
| Dış veri | `public-apis` | İkon, görsel, sahte backend, IP/domain/hava vb. harici veri kaynağı gerekirse |
| Tasarım sistemi denetimi | `design:design-system` | Token/bileşen tutarlılığı, hardcoded değer ve isimlendirme sapması yakalama |
| UX metni | `design:ux-copy` | Buton, hata mesajı, boş durum, onay diyaloğu metinleri |
| Erişilebilirlik denetimi | `design:accessibility-review` | WCAG 2.1 AA denetimi: kontrast, klavye, dokunma hedefi, ekran okuyucu |
| Tasarım eleştirisi | `design:design-critique` | Bitmiş sayfada hiyerarşi, tutarlılık, kullanılabilirlik turu |
| Tarayıcıda görsel doğrulama | `built-in-browser` / `chrome-browser` | Siteyi gerçekten açma, ekran görüntüsü, konsol hatası okuma (hangisi: kullanıcının "Preferred browser" ayarı) |
| Artifact kontrolü | `artifact-emulator` | Claude'da artifact olarak yayınlanan sayfayı görsel kontrol (yalnızca artifact ise) |
| Kod incelemesi | `engineering:code-review` | Yayın öncesi güvenlik, performans, edge case taraması |
| Dokümantasyon | `engineering:documentation` | README, kurulum ve bakım notları |
| Sistem tasarımı | `engineering:system-design` | Backend/işlev varsa: API, veri modeli, servis sınırları (admin paneli, randevu, üyelik, ödeme) |
| Mimari karar | `engineering:architecture` | Teknoloji seçimini (framework, hosting, CMS) trade-off'larıyla ADR olarak belgeleme |
| Test-önce geliştirme | `superpowers:test-driven-development` | İşlevsel kod (form, API, rezervasyon, auth) yazılırken; salt görsel işte zorunlu değil |
| İzole çalışma | `superpowers:using-git-worktrees` | Mevcut siteye özellik/yeniden tasarım eklerken ana dalı bozmadan çalışma |
| Rakip/referans araştırması | `deep-research` | Keşif aşamasında sektör, rakip ve referans site analizi |
| Video | `video-making` | Hero/tanıtım videosu gerekirse (kullanıcının verdiği video dosyasını düzenlemek için değil) |
| Seslendirme | `voice-generation` | Anlatım/dış ses gerekirse (TTS) |
| Yayın sonrası analiz | `data:analyze` | Analitik ve trafik verisini yorumlama, dönüşüm/terk noktaları |
| Web animasyonu (zorunlu kurulum) | `gsap-core`, `gsap-timeline`, `gsap-scrolltrigger`, `gsap-react`, `gsap-frameworks`, `gsap-plugins`, `gsap-utils`, `gsap-performance` (grup adı: `gsap`) | JS ile hareket: timeline, scroll tetikli animasyon, React/Next entegrasyonu, SVG, performans |
| 3D / WebGL (zorunlu kurulum) | `threejs-*` (13 skill: fundamentals, geometry, materials, lighting, textures, loaders, shaders, animation, interaction, postprocessing, performance, asset-pipeline, react-three-fiber; grup adı: `threejs`) | three.js sahneleri; yalnızca 3D tasarım tezine hizmet ediyorsa |
| KVKK uyumu (zorunlu kurulum) | `turkey-kvkk` | KVKK (6698): aydınlatma, açık rıza, VERBİS, veri aktarımı, çerez, ilgili kişi hakları; kişisel veri işleyen her sitede |

> Not: `impeccable` ve `ui-ux-pro-max` kullanılan ortamda kurulu değilse (ör. claude.ai tarafında listede görünmüyor), Claude Code tarafında kurulu olmalı. Kurulu değilse kuralı atlama: Bölüm 1.1'i uygula.

**superpowers'tan alınanlar (gerekli kısımlar):** brainstorming, writing-plans, systematic-debugging, verification-before-completion. Diğerleri (TDD, worktree, subagent) yalnızca iş gerçekten gerektiriyorsa ve kullanıcı isterse.

### 1.1 Eksik Skill Kurulumu

Bir skill çağrılamıyorsa veya listede yoksa:

1. **Atlama.** Eksik skill'lerin tam listesini tek mesajda söyle.
2. **Onay iste.** Claude Code'da terminal erişimin varsa komutu çalıştırmadan önce kullanıcıdan onay al. Terminal yoksa (web/masaüstü uygulaması) aşağıdaki komutları ver, kullanıcı kendi terminalinde çalıştırsın.
3. **Kurulumdan sonra** Claude Code'u yeniden başlat veya yeni oturum aç; `ls ~/.claude/skills` ve `/skills` ile skill'in geldiğini doğrula. Kurulum başarısız olursa kullanıcıya söyle; sessizce devam etme.
4. **Güvenlik:** Hepsi topluluk skill'idir. Kurmadan önce SKILL.md'yi oku. `impeccable` oturum başına bir Node betiği (`context.mjs`) çalıştırır; bunu kullanıcıya belirt. Müşteri/ticari iş için `impeccable` deposunun LICENSE dosyasını kontrol et.
5. **Global kur:** Kullanıcı düzeyine (`~/.claude/skills`) kurulur; böylece her projede geçerli olur.
6. **Zorunlu kurulum grupları:** `gsap`, `threejs` ve `turkey-kvkk` eksik bırakılamaz. Eksikse atlama; ilk iş olarak kurulumu öner (onay al, komutu ver). Kuruluysa ilgili iş geldiğinde mümkün olduğunca kullan (Bölüm 5.3, 5.4 ve 7).

Gereksinimler: git, Node.js (`npx`), Python 3 (`ui-ux-pro-max` için). `npx` ile kurulanlar `-g` (global) ve `-a claude-code` bayraklarını kullanır; kurulum sonrası `has` kontrolü başarısız olursa konumu `ls ~/.claude/skills ~/.agents/skills` ile bak.

```bash
#!/usr/bin/env bash
# Eksik skill'leri kullanıcı düzeyinde (global) kurar.
# Kullanım:  bash install-missing.sh [skill ...]   (argümansız: listedeki yüklü olmayan hepsi)
set -euo pipefail
DEST="$HOME/.claude/skills"; TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT; mkdir -p "$DEST"

has()   { case "$1" in threejs) set -- threejs-fundamentals ;; gsap) set -- gsap-core ;; esac; [ -f "$DEST/$1/SKILL.md" ]; }
clone() { [ -d "$TMP/$2" ] || git clone --depth 1 --quiet "$1" "$TMP/$2"; }
put()   { rm -rf "$DEST/$2"; cp -r "$1" "$DEST/$2"; rm -rf "$DEST/$2/evals" "$DEST/$2/.git"; }
rename_skill() { sed -i.bak "0,/^name: .*/s//name: $2/" "$DEST/$1/SKILL.md" && rm -f "$DEST/$1/SKILL.md.bak"; }

install_one() {
  case "$1" in
    impeccable)    npx -y skills add pbakaus/impeccable --skill impeccable -g -a claude-code -y ;;
    security-audit) npx -y skills add cloudflare/security-audit-skill --skill security-audit -g -a claude-code -y ;;
    ui-ux-pro-max) npx -y skills add https://github.com/nextlevelbuilder/ui-ux-pro-max-skill --skill ui-ux-pro-max -g -a claude-code -y ;;
    threejs)       npx -y skills add cloudai-x/threejs-skills -g -a claude-code -y ;;
    gsap)          npx -y skills add https://github.com/greensock/gsap-skills -g -a claude-code -y ;;
    turkey-kvkk)   npx -y skills add mukul975/Privacy-Data-Protection-Skills --skill turkey-kvkk -g -a claude-code -y ;;
    color-palette-nhat)   clone https://github.com/nhatmobile1/claude-skills.git nhat
                          put "$TMP/nhat/skills/color-palette" color-palette-nhat; rename_skill color-palette-nhat color-palette-nhat ;;
    color-expert)         clone https://github.com/meodai/skill.color-expert.git meodai
                          put "$TMP/meodai" color-expert ;;
    color-palette-jezweb) clone https://github.com/jezweb/claude-skills.git jezweb
                          put "$TMP/jezweb/plugins/design-assets/skills/color-palette" color-palette-jezweb; rename_skill color-palette-jezweb color-palette-jezweb ;;
    copywriting|copy-editing|product-marketing|ai-seo|programmatic-seo|seo-audit|schema|site-architecture|link-building)
                          clone https://github.com/coreyhaines31/marketingskills.git mkt
                          put "$TMP/mkt/skills/$1" "$1" ;;
    landing-page-copy)    clone https://github.com/rampstackco/claude-skills.git ramp
                          put "$TMP/ramp/skills/landing-page-copy" landing-page-copy ;;
    ux-writing)           clone https://github.com/content-designer/ux-writing-skill.git cdes
                          rm -rf "$DEST/ux-writing"; mkdir -p "$DEST/ux-writing"
                          cp -r "$TMP/cdes/SKILL.md" "$TMP/cdes/LICENSE" "$TMP/cdes/references" "$TMP/cdes/templates" "$TMP/cdes/docs" "$TMP/cdes/examples" "$DEST/ux-writing/" ;;
    humanizer)            clone https://github.com/blader/humanizer.git blader
                          rm -rf "$DEST/humanizer"; mkdir -p "$DEST/humanizer"
                          cp "$TMP/blader/SKILL.md" "$TMP/blader/LICENSE" "$DEST/humanizer/" ;;
    *) echo "Bilinmeyen skill: $1" >&2; return 1 ;;
  esac
}

ALL="threejs gsap turkey-kvkk impeccable security-audit ui-ux-pro-max color-palette-nhat color-expert color-palette-jezweb copywriting copy-editing product-marketing landing-page-copy ux-writing humanizer seo-audit ai-seo programmatic-seo schema site-architecture link-building"
for s in ${@:-$ALL}; do
  if has "$s"; then echo "yüklü     $s"
  else echo "kuruluyor $s"; install_one "$s" && echo "tamam     $s" || echo "HATA      $s"; fi
done
```

Alternatif kurulum yolları:
- `impeccable`: `npx impeccable skills install` (kullanılan aracı otomatik algılar) veya Claude Code içinde `/plugin marketplace add pbakaus/impeccable`.
- `ui-ux-pro-max`: `npm install -g ui-ux-pro-max-cli && uipro init --ai claude` veya `/plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill`, ardından `/plugin install ui-ux-pro-max@ui-ux-pro-max-skill`.
- `security-audit`: `cloudflare/security-audit-skill` (MIT lisans, Cloudflare). Aynı adı taşıyan başka depolar da var (ör. netresearch, ruvnet, aakash-dhar); bu belgede kastedilen Cloudflare'inkidir. Başka bir depo istenirse kullanıcıya sorulur.
- Not: `pbakaus/impeccable` deposundaki eski `frontend-design` skill'i `impeccable` adına taşınmıştır (kullanımdan kalkmış); Anthropic'in `frontend-design` skill'i ayrıdır ve bu tabloda o kastedilir.

---

## 2. Keşif Protokolü (kod/tasarımdan ÖNCE sorulacaklar)

Cevabı bilinmeyen her madde için kullanıcıya sor. Tek mesajda, gruplayarak, çoktan seçmeli öner:

1. **Amaç:** Site ne işe yarıyor? Tek bir birincil hedef (satış, randevu, portfolyo, bilgi, kayıt…).
2. **Kitle:** Kim kullanacak? Cihaz, yaş, teknik seviye, dil.
3. **Marka:** Ad, logo var mı? Renk/yazı tipi tercihi? Ton (ciddi, sıcak, teknik, oyuncu…)?
4. **İçerik:** Gerçek metin ve görseller var mı? Hangi sayfalar/bölümler? Yoksa kim sağlayacak?
5. **Referans:** Beğenilen 2–3 site ve **neden** beğenildiği. Nelerden hoşlanılmadığı.
6. **Kısıtlar:** Teknoloji (Next.js, Astro, düz HTML, ASP.NET SPA…), hosting/domain, bütçe, tarih, SEO ihtiyacı, çok dillilik.
7. **İşlevsellik:** Form, admin paneli, blog, ödeme, randevu, üyelik, analitik?
8. **Başarı ölçütü:** Bitmiş sayılması için ne olmalı?

Kurallar:
- Cevaplanmamış kritik madde varsa **bekle**; varsayım yapman gerekirse varsayımı yaz ve onay iste.
- Küçük düzenlemelerde (tek bileşen, tek hata) yalnızca eksik olan maddeler sorulur, tamamı değil.
- Soruyu uzatma: önce en kritik 3–5 soru, gerisi devamında.

---

## 3. Tasarım Yönü Belirleme

Kodlamadan önce tek paragrafta **tasarım tezi** yaz ve onaya sun:

- **Konsept:** Siteyi ayırt edici yapan tek fikir (ör. "editoryal dergi", "teknik şematik", "sıcak zanaat").
- **Ton:** 3 sıfat. Zıt kutuplarla netleştir (ör. "sakin ama güvenilir, soğuk değil").
- **İmza öğe:** Akılda kalacak 1 görsel/etkileşim kararı (tipografik ölçek, grid kırılması, hareket dili…).
- **Neden bu kitleye uygun:** Bir cümle.

### 3.1 Renk Seçimi Protokolü (token tanımından ÖNCE, zorunlu)

Renk, keşif cevaplarına (içerik, kitle, durum, ton) göre belirlenir; zevke veya alışkanlığa göre değil.

1. `color-palette-nhat` (alana özel paletler) ve `color-expert` (teori) skill'lerini çağır; `ui-ux-pro-max` sektör paletlerini de tara.
2. Kullanıcıya **tam 6 renk kombinasyonu** sun. Her biri için:
   - Ad ve 1 cümlelik kavram
   - Roller: zemin, yüzey, metin, soluk metin, ana renk, vurgu, kenarlık (hex)
   - Neden bu içeriğe ve bu kitleye/duruma uygun (duygu, güven, enerji, ciddiyet vb.)
   - Kontrast sonucu (metin/zemin çiftleri AA veya APCA geçti mi)
   - Riski: hangi jenerik kalıba yaklaşabilir
3. 6 seçenek **gerçekten farklı yönlerde** olmalı: sıcak/soğuk, açık/koyu, yüksek/düşük doygunluk, klasik/cesur. Aynı paletin tonlarını 6 diye sunma.
4. Yasaklı renk kalıpları (Bölüm 4) listede gerekçesiz yer almaz. Mor→mavi gradient, turuncu-camgöbeği ikilisi ve "genel teknoloji mavisi" varsayılan olarak dışarıda.
5. Kullanıcı birini seçer veya harmanlar. Marka rengi varsa `color-palette-jezweb` ile skalaya genişletilir. Seçimden sonra token'lar yazılır.
6. Kurallar: 60-30-10 dağılımı, 1 baskın + 1 vurgu, tonlu nötrler (OKLCH ile), dark mode isteniyorsa ayrı doğrulama, renk tek başına anlam taşımaz (ikon/metin eşlik eder).

Skill betiklerinin üreteceği skalalar **doğrulanmadan kullanılmaz**: açık uçlar (50/100) ve koyu uçlar OKLCH ile gözden geçirilir, tüm metin/zemin çiftleri ölçülür.

Sonra tokenları tanımla ve **tüm projede yalnızca onları kullan**:

```
Renk:      bg / surface / text / muted / accent / accent-fg / border / danger / success
           (1 baskın + 1 vurgu; nötrler tonlu, saf #000/#fff yok)
Tipografi: display + body (en fazla 2 aile), ölçek (ör. 1.25 modüler), satır yüksekliği, ağırlık seti
Boşluk:    4/8 tabanlı ölçek (4, 8, 12, 16, 24, 32, 48, 64, 96, 128)
Yarıçap:   tek tutarlı set (ör. 2 / 6 / 12 / full)
Gölge:     en fazla 2–3 katman, renkli/yumuşak, ham siyah gölge yok
Hareket:   süre seti (120 / 200 / 320 ms), tek easing ailesi
Grid:      12 kolon, max-width ve gutter tanımlı, breakpoint'ler: 360 / 768 / 1024 / 1440
```

Tokenlar CSS değişkeni veya Tailwind theme olarak tek yerde durur; bileşenlerde sabit (hardcoded) değer yok.

---

## 4. Yasaklı Kalıplar (AI-generic tasarımın imzaları)

Aşağıdakiler **gerekçesiz** kullanılmaz. Kullanılacaksa nedeni tasarım tezinde yazılı olmalı.

**Görsel**
- Mor→mavi/pembe gradient arka plan, gradient metin, "aurora/blob" gölgeleri.
- Her şeyin kart içinde olması; aynı yarıçap + aynı gölgeli kart ızgarası.
- Glassmorphism'in her yere serpiştirilmesi.
- Emoji'yi ikon yerine kullanmak; her başlığın yanında rastgele ikon.
- Stok "SaaS dashboard mockup" ve genel 3D blob/illüstrasyonlar.
- Saf siyah arka plan + neon vurgu klişesi.

**Tipografi**
- Varsayılan sistem fontu veya yalnızca Inter/Roboto/Arial ile bırakılmış arayüz.
- Başlık/gövde arasında ayrım olmayan, tek ağırlıklı, hiyerarşisiz metin.
- Ortalanmış uzun paragraflar; 75 karakteri aşan satır uzunluğu.

**Yapı / Düzen**
- Klişe sıra: hero → 3 özellik kartı → logo şeridi → fiyat → SSS → CTA bandı (içerik gerektirmiyorsa).
- Her bölümün simetrik, ortalı, eşit boşluklu olması; hiçbir yerde gerilim/asimetri olmaması.
- "Revolutionize / Seamless / Unlock / Elevate / Next-gen" tipi içi boş metinler; lorem ipsum.

**Davranış**
- Her öğede aynı fade-up animasyonu; amaçsız parallax; scroll-hijack.
- Hover'da sadece `scale(1.05)`.
- Sahte "10.000+ mutlu müşteri", sahte yorum/avatar.

**Süreç**
- Soru sormadan tahminle sayfa üretmek.
- Skill'leri çağırmadan başlamak.
- Referans bakmadan "ilk akla gelen" düzeni kopyalamak.

**Bunun yerine:** belirgin tipografik karakter, cesur ama kontrollü ölçek farkı, bilinçli asimetri ve beyaz boşluk, gerçek içerik, tek tutarlı hareket dili, tonlu nötrler, içeriğe özgü düzen.

### 4.1 "AI Slop" 20 İşareti (kaynak: jonahwest.ai)

Bunların hiçbiri tek başına kötü değildir; sorun yığılmasıdır. Kural: **Listedeki bir işaret gerekçesiz kullanılmaz; aynı sitede 3 veya daha fazlası birlikte görünüyorsa tasarım başarısız sayılır** ve baştan düşünülür. Her işaret için tasarım tezinde ya "kullanılmadı" ya da "şu gerekçeyle kullanıldı" denmelidir.

| # | İşaret | Ne yapılır |
|---|---|---|
| 1 | Her butonda ok (→) | Ok yalnızca gerçekten yön/ilerleme anlatıyorsa; her CTA'ya otomatik eklenmez |
| 2 | Kelimeler arasında küçük noktalar (·) | Meta satırlarda ve etiketlerde ayırıcı olarak nokta yığma; boşluk, çizgi veya düzen kullan |
| 3 | Aşırı "eyebrow" (başlık üstü küçük etiket) | Her bölümde yok; yalnızca gerçekten bilgi taşıyorsa |
| 4 | Krem arka planlar | Krem/bej zemin varsayılan olmaz; renk protokolünden (Bölüm 3.1) gerekçeli gelir |
| 5 | Başlıkta tek italik kelime | Vurgu için hazır kalıp değil, içeriğe göre tipografik karar |
| 6 | Parıltı (sparkle) ikonları | Yapay zekâ/sihir imgesi olarak kullanılmaz |
| 7 | Her şey kart içinde | İçerik her zaman kutuya konmaz; boşluk, çizgi, tipografi ve hizayla grupla |
| 8 | "Quiet" kelimesi (Türkçede "sessiz" gibi karşılıkları) | Metinde şablon sözcük olarak yığılmaz ("quiet luxury", "sessiz güven" vb.) |
| 9 | Numaralı bölümler (01, 02, 03…) | Yalnızca gerçek sıra/adım varsa; süs olarak değil |
| 10 | Nabzı atan yeşil noktalar | "Canlı/çevrimiçi" durumu gerçekten varsa; süs olarak değil |
| 11 | Hero arkasında bulanık parlamalar (glow) | Yasak (Bölüm 4 görsel listesinde zaten var) |
| 12 | Instrument Serif yazı tipi | Varsayılan seçim olamaz; yazı tipi tez ve markaya göre seçilir |
| 13 | Renkli sol kenarlık | Callout ve kartlarda "renkli sol çizgi" kalıbı kullanılmaz |
| 14 | Arka arkaya üç ikonlu kart | Klişe özellik sırası (Bölüm 4 yapı listesi); içeriğe özgü düzen kur |
| 15 | Başlık üstünde hap (pill) etiket | "Yeni", "Beta" gibi gerçek bilgi yoksa konmaz |
| 16 | "Real" kelimesi (Türkçede "gerçek" gibi) | Metinde güvence sözcüğü olarak yığılmaz ("gerçek sonuçlar", "gerçek insanlar") |
| 17 | Uydurma istatistikler | Kesinlikle yok (Altın Kural 5) |
| 18 | İki kelimelik cümleler | "Hızlı. Güvenli. Basit." gibi ritim kalıbı kullanılmaz; doğal cümle kur |
| 19 | Kaydırınca solarak beliren bölümler | Her bölüme aynı fade-in uygulanmaz; scroll hareketi içeriğe anlam katarıyorsa kullanılır (Bölüm 4 davranış listesi) |
| 20 | Dithering (nokta-tarama dokusu) | Tasarım tezi gerektirmiyorsa kullanılmaz |

Kontrol: Tasarım tezinde bu 20 madde için tek satırlık durum notu bulunur. `impeccable` ve `design:design-critique` turlarında (Bölüm 7, adım 9) bu liste ayrıca sayılır; 3 veya daha fazla işaret birlikteyse yeniden tasarım yapılır.

---

## 5. Kalite Tabanı (her projede)

**Erişilebilirlik (minimum):** WCAG AA kontrast (4.5:1 metin, 3:1 büyük metin/UI), tam klavye erişimi, görünür `:focus-visible`, anlamlı HTML (landmark, heading sırası), `alt` metinleri, dokunma hedefi ≥ 44×44 px, `prefers-reduced-motion` desteği, form etiketleri ve hata mesajları.

**Responsive:** Mobil-önce. 360, 768, 1024, 1440 genişliklerinde yatay kaydırma yok, metin taşması yok, görsel bozulması yok.

**Performans:** LCP < 2.5 s hedefi, görsellerde boyut + modern format (WebP/AVIF) + `loading="lazy"` (ilk ekran hariç), font alt kümeleme + `font-display: swap`, gereksiz JS/animasyon kütüphanesi yok (GSAP yalnızca CSS'in yetmediği hareket için; three.js ağırdır, yalnızca 3D tasarım tezine hizmet ediyorsa; bundle boyutu izlenir), CLS ≈ 0.

**SEO / Meta:** Tekil `<title>` ve `description`, OG/Twitter kartları, `canonical`, `sitemap.xml`, `robots.txt`, uygun şema işaretleme, 404 sayfası, favicon seti.

**Güvenlik/Gizlilik:** Gizli anahtarlar istemciye girmez, formlarda doğrulama + spam koruması; KVKK/çerez yükümlülükleri için Bölüm 5.3.

### 5.1 Site İçi Metin Kuralları (Türkçe ve genel)

Metin, tasarımın parçasıdır; yer tutucu metinle bitirilmez. Sırayla: `product-marketing` (bağlam) → `copywriting` / `landing-page-copy` (sayfa metni) → `ux-writing` + `design:ux-copy` (arayüz metni) → `copy-editing` (cila) → `humanizer` (son temizlik).

1. **Hitap tek:** Projeye başlarken sen/siz seçimi sorulur ve tüm sitede (menü, form, hata, e-posta, bildirim) aynı kalır. Karışık hitap hatadır.
2. **Çeviri kokusu yasak:** İngilizceden birebir kalıplar ("Hemen başlayın", "Güçlü çözümler", "Sorunsuz deneyim", "Geleceğe adım atın"), gereksiz büyük harf ve Title Case başlıklar, "-ing" yapılarının uzun Türkçe karşılıkları, sürekli edilgen cümle. İngilizce skill'lerin kalıplarını (formül, başlık şablonu) Türkçeye çevirerek **değil**, Türkçe düşünerek uygula.
3. **Gerçek içerik zorunlu:** Sahte yorum, uydurma rakam, sahte müşteri/logo ve lorem ipsum yok. İçerik yoksa açıkça işaretli placeholder (`[İÇERİK GEREKLİ: ...]`) konur ve kullanıcıya listelenir. Söz verilmeyen şeyi iddia eden metin (örn. "%100 garanti", "en iyi") kullanıcı onayı olmadan yazılmaz.
4. **Ton, marka ve kitleye göre:** Ton keşif cevaplarından (Bölüm 2) gelir. Hassas alanlarda (sağlık, psikoloji, hukuk, finans) sakin, abartısız, vaatsiz bir dil kullanılır; baskı kuran aciliyet ve korku dili yok.
5. **Karakter ve tipografi:** ı/İ, ş/Ş, ğ/Ğ, ç, ö, ü doğru; `lang="tr"`; Türkçe büyük/küçük harf dönüşümü (CSS `text-transform` ve JS `toLocaleUpperCase('tr')` ile `i`→`İ`) doğrulanır; gerçek tırnaklar (“ ”), tek tür tire, "%" ve sayı biçimi Türkçe (virgül ondalık, nokta binlik).
6. **Metin uzunluğu ve okunabilirlik:** Başlık kısa ve somut, paragraf kısa, satır ≤ 75 karakter, her bölümde tek ana mesaj, her sayfada tek birincil CTA. CTA metni sonucu söyler ("Randevu al", "Teklif iste"), "Gönder"/"Tamam" gibi boş fiiller değil.
7. **Arayüz metni:** Hata mesajı ne olduğunu ve nasıl düzeltileceğini söyler; suçlayıcı değildir. Boş durumlar yönlendirir. Onay diyaloğu eylemi adıyla anar.
8. **AI kokusu:** Her metin teslim öncesi `humanizer` ve `ai-tells` kontrolünden geçer: abartılı sıfat, üçlü sayma, "…sadece X değil, aynı zamanda Y", dolgu cümle, boş vaatler temizlenir; sonra Türkçe sesi korunarak okunur.

### 5.2 SEO Kuralları (`seo-audit`, `ai-seo`, `schema`, `site-architecture`)

- Başlık/title ve description tekil ve doğru uzunlukta; **tek `<h1>`**, anlamlı başlık sırası.
- Anahtar kelime doğal geçer; tıka basa anahtar kelime yok, Türkçe ek/çekim varyasyonları doğal kullanılır.
- URL'ler Türkçe karaktersiz, kısa ve tutarlı (`/hakkimizda`, `/blog/...`); site mimarisi `site-architecture` ile planlanır, derin iç içe yapı kurulmaz.
- Şema (JSON-LD) içeriğe uygun türde ve doğrulanmış (Organization, LocalBusiness, Article, FAQ yalnızca gerçek içerik varsa).
- `hreflang`, `canonical`, `sitemap.xml`, `robots.txt`, OG/Twitter kartları, 404 ve yönlendirmeler yayın öncesi kontrol edilir.
- `ai-seo`: yapay zekâ aramaları için net, alıntılanabilir, gerçek bilgi içeren içerik; sahte "uzman" sinyali üretilmez.
- `programmatic-seo` ve `link-building`: yalnızca iş gerçekten gerektiriyorsa; ince/kopya sayfa üretimi ve riskli bağlantı taktikleri yok (skill'in risk politikası bağlayıcıdır).
- Yayın öncesi `seo-audit` çalıştırılır; bulgular kapanmadan yayına çıkılmaz.

### 5.3 KVKK (`turkey-kvkk`)

Kişisel veri toplayan veya işleyen her sitede (form, randevu, üyelik, bülten, yorum, çerez/analitik, harici font/CDN/harita/video gömme, hosting konumu) ve Türkiye'ye hizmet veren her sitede `turkey-kvkk` çalıştırılır; sonuçlar tasarıma ve metne yansıtılır.

- **Aydınlatma metni:** Her formun yanından ve footer'dan erişilir; kim topluyor, hangi amaçla, hangi hukuki sebeple, ne kadar saklanıyor, başvuru yolu nedir açıkça yazılır.
- **Açık rıza:** Gerektiği yerde ayrı, ön işaretsiz ve metne bağlı onay kutusu; aydınlatma ile rıza aynı kutuda birleştirilmez.
- **Çerez bandı (her sitede zorunlu):** Her sitede çerez izin bandı bulunur; çerez kullanmayan bir site olsa bile bant yerleştirilir ve gerçek durum yazılır. Bantta **"Kabul et"**, **"Reddet"** ve **"Tercihleri yönet"** (zorunlu, analitik, pazarlama gibi kategoriler) seçenekleri yer alır; reddet kabul kadar görünür olur, hiçbir seçenek önceden işaretli gelmez. Zorunlu olmayan çerez ve izleyiciler (analitik, harita, video, font CDN dahil) onaydan önce yüklenmez. Seçim kayıt altına alınır, süre dolunca yeniden sorulur ve footer'daki "Çerez tercihleri" bağlantısıyla her an değiştirilebilir. Bant çerez/aydınlatma metnine bağlanır, klavye ve ekran okuyucu ile kullanılabilir olur (odak yönetimi, `role="dialog"` veya uygun landmark), içeriği kapatmaz ve CLS yaratmaz, giriş/çıkış hareketi tek hareket dilinden gelir (Bölüm 5.5). Yalnızca "Kabul et"e zorlayan karanlık desenler (gizlenmiş reddet, kaydırarak onay sayma) yasaktır.
- **Veri minimizasyonu:** Form yalnızca gerekli alanları ister; "isteğe bağlı" alanlar açıkça işaretlenir.
- **Yurt dışı aktarım:** Analitik, font CDN, e-posta servisi, harita, video gömme, hosting gibi yurt dışına veri götüren hizmetler listelenir ve skill'in aktarım adımıyla değerlendirilir.
- **Özel nitelikli veri** (sağlık, psikoloji, din, biyometrik vb.): Mümkünse form bu bilgiyi hiç istemeyecek şekilde tasarlanır (örn. randevu formunda şikâyet/sağlık detayı sorulmaz). Gerekliyse açık rıza ve ek önlemler hukukçuyla planlanır.
- **VERBİS ve yükümlülükler:** Veri sorumlusunun VERBİS kaydı gerekip gerekmediği ve metinlerin güncelliği yayın öncesi kullanıcıya ve hukuk uzmanına bırakılan açık madde olarak listelenir.
- **Uyarı:** Bu hukuki danışmanlık değildir. Skill çıktısı referanstır; mevzuat değişir, yayın öncesi güncel kontrol ve avukat/uzman onayı gerekir. Teslimde bunu kullanıcıya belirt.

### 5.4 Hareket ve 3D (`gsap-*`, `threejs-*`)

- **GSAP:** Kuruluysa JS ile hareket gerektiğinde (timeline, scroll tetikli animasyon, SVG, sayfa geçişi, React/Next hareketi) varsayılan kütüphane odur; basit hover/focus geçişleri CSS'te kalır. Hareket, tasarım tezindeki tek hareket dilinden gelir (Bölüm 3 ve 4'teki yasaklar geçerli). `prefers-reduced-motion` desteklenir ve `gsap-performance` kuralları uygulanır.
- **three.js:** Kuruluysa ve tasarım tezi 3D/WebGL gerektiriyorsa (ürün/model, etkileşimli sahne, shader arka plan) `threejs-*` kullanılır; süs için 3D eklenmez. Performans bütçesi (mobilde düşük poligon, DPR sınırı, lazy load, statik yedek görsel), `prefers-reduced-motion` ve erişilebilir alternatif zorunludur. React projelerinde `threejs-react-three-fiber`.
- Hassas alanlarda (sağlık, psikoloji, hukuk) hareket ve 3D sakin ve abartısız tutulur.

### 5.5 Zorunlu Hareket ve Etkileşim Kataloğu (24 madde)

Aşağıdaki 24 madde her sitenin hareket temelidir (kaynak: shiv.remastered, Part 1 ve Part 2). İlke: **tasarım ve yerleşim aynı kalır, yalnızca hareket kalite katar.** Her proje planında bu tablo tek tek gözden geçirilir; maddenin karşılığı olan bir bileşen sitede varsa uygulanır. Karşılığı olan bileşen yoksa o madde için sahte bileşen uydurulmaz, plana "bu sitede bileşen yok" notu düşülür. Atlanan her madde teslimde gerekçesiyle listelenir.

**Part 1: Temel mikro etkileşimler**

| # | Madde | Sitede karşılığı |
|---|---|---|
| 1 | Button press | Tüm buton ve tıklanabilirlerde basma geri bildirimi (scale/derinlik) |
| 2 | Tab indicator | Sekme, menü, filtre çubuğunda kayan gösterge |
| 3 | Number counter | İstatistik, fiyat, sayaç alanlarında sayı animasyonu |
| 4 | Expanding cards | Kartın yerinde genişleyip detay açması |
| 5 | Magnetic buttons | Ana CTA'larda imlece çekilme (yalnızca fare/hover cihaz) |
| 6 | Mouse spotlight | İmleci izleyen ışık/vurgu (yalnızca fare/hover cihaz) |
| 7 | Icon morphing | Menü↔kapat, oynat↔duraklat, kopyala↔tamam gibi ikon dönüşümü |
| 8 | Expanding buttons | Tıklanınca açılan/genişleyen buton ve eylem grupları |
| 9 | Slide direction | Sayfa, sekme, slider geçişlerinde yön farkındalığı (ileri sağdan, geri soldan) |
| 10 | Animated sorting | Liste/ızgara sıralama ve filtrelemede öğelerin yer değiştirmesi (FLIP) |
| 11 | Drag and drop | Sürükle-bırak (sıralama, dosya yükleme alanı, kanban); yoksa uydurma |
| 12 | Interruptible animations | Hiçbir animasyon kilitlemez; yarıda kesilen hareket mevcut durumdan geri döner |
| 13 | Animated undo | Silme/arşivleme sonrası "geri al" ile öğenin animasyonlu geri dönüşü |

**Part 2: Durum, geri bildirim ve gelişmiş etkileşimler**

| # | Madde | Sitede karşılığı |
|---|---|---|
| 1 | Theme switching | Açık/koyu tema geçişinde tek seferlik akıcı geçiş (View Transitions veya GSAP) |
| 2 | Progress indicators | Sayfa okuma/scroll ilerlemesi, form adımı, yükleme ilerlemesi |
| 3 | Skeleton transition | Skeleton'dan gerçek içeriğe yumuşak geçiş; ani içerik sıçraması yok |
| 4 | Input feedback | Alan odağı, doğrulama, hata ve başarı durumları için animasyonlu geri bildirim |
| 5 | Elastic overscroll | Kaydırılabilir alanların uçlarında esneme (mobil dahil) |
| 6 | Swipe actions | Liste öğelerinde kaydırarak eylem (mobil/dokunmatik); yoksa uydurma |
| 7 | Hold to confirm | Geri alınamaz eylemlerde basılı tutarak onay |
| 8 | Floating toolbar | Seçim veya bağlama göre beliren yüzen araç çubuğu |
| 9 | Particle feedback | Başarılı eylemde (gönderim, beğeni, kopyalama) küçük, kısa, ölçülü parçacık geri bildirimi |
| 10 | Multi-selection stacking | Çoklu seçimde öğelerin istif/sayaç ile toplanması |
| 11 | Empty-state transition | Boş durumdan dolu duruma ve geri geçişte animasyonlu değişim |

**Uygulama kuralları:**
- **Tek hareket dili:** Süre, easing ve yay (spring) değerleri tasarım tezindeki hareket tokenlarından gelir; her madde farklı bir "stil" taşımaz.
- **Araç seçimi:** Basit durum geçişleri CSS; zaman çizelgesi, scroll, FLIP, sürükleme, parçacık ve karmaşık sıralama `gsap-*` ile (kuruluysa). Kurulu değilse Bölüm 1.1 gereği önce kurulum önerilir.
- **Performans:** Yalnızca `transform` ve `opacity` animasyonu; düzen tetikleyen özellikler (width/height/top/left) animasyona sokulmaz. `gsap-performance` kuralları geçerlidir.
- **Erişilebilirlik:** `prefers-reduced-motion` altında madde sade bir fade veya anlık değişime iner; klavye ve ekran okuyucu karşılığı olmayan etkileşim (sürükle, kaydır, basılı tut) için her zaman erişilebilir alternatif (buton, menü) sunulur. Hold to confirm için ayrıca tek dokunuşlu erişilebilir yol bulunur.
- **Dokunmatik cihaz:** Magnetic ve spotlight yalnızca `hover: hover` ve `pointer: fine` cihazlarda çalışır; mobilde bunların yerine basma geri bildirimi kullanılır.
- **Ölçü:** Mikro etkileşim 150 ms altı ile 400 ms arası; büyük geçişler 600 ms'yi aşmaz. Particle feedback süs değil geri bildirimdir, sakin/hassas alanlarda (sağlık, psikoloji, hukuk) kapatılır veya çok kısık tutulur.
- **Çekirdek içerik hareketsiz kalmaz ama bağımlı da olmaz:** Hareket kapalıyken/başarısızken site tam işlevli kalır.
- **Doğrulama:** Bu bölümdeki her uygulanan madde tarayıcıda gerçekten denenir (mobil ve masaüstü, reduced-motion açık/kapalı, hızlı art arda tıklama ile kesme testi).

### 5.6 UX ve Animasyon 19 İlke (kaynak: bendoescareer)

Bu 19 ilke, Bölüm 5.5'teki 24 maddelik katalogla birlikte hareket ve etkileşim kararlarının gerekçesidir. Her ilke, karşılığı olan bileşen sitede varsa uygulanır; yoksa uydurma bileşen eklenmez, plana "yok" notu düşülür ve teslimde listelenir. Çakışan maddelerde (rolling numbers ile number counter, skeleton screens ile skeleton transition, rubber banding ile elastic overscroll, fling ile swipe actions, morph ile icon morphing, interruptible motion ile interruptible animations) tek uygulama yeterlidir, iki kez yapılmaz.

| # | İlke | Sitede uygulaması |
|---|---|---|
| 1 | Rolling numbers | Sayılar değişirken hane hane yuvarlanır (istatistik, fiyat, sayaç); sayı gerçek veriden gelir |
| 2 | Staggering | Liste/ızgara öğeleri 30–80 ms aralıkla sırayla girer; toplam süre 600 ms'yi aşmaz |
| 3 | Exaggeration | Ana eylemlerde (gönder, onayla, beğen) hareket hafifçe abartılır; hassas alanlarda (sağlık, psikoloji, hukuk) kısık tutulur |
| 4 | Shared element transitions | Liste→detay, kart→sayfa geçişinde aynı öğe iki ekran arasında taşınır (View Transitions API veya GSAP Flip) |
| 5 | Origin awareness | Açılan öğe (menü, popover, modal, tooltip) tetikleyicisinden doğar ve oraya kapanır (`transform-origin`) |
| 6 | Morph | İkon ve şekil dönüşümleri kesmeden akar (menü↔kapat, oynat↔duraklat, kopyala↔tamam) |
| 7 | Scroll snap | Carousel, bölüm ve galeri kaydırmasında `scroll-snap` ile net duraklar; klavye ve odağın erişimi bozulmaz |
| 8 | Squash and stretch | Zıplayan/esneyen öğelerde ölçek deformasyonu; yalnızca oyuncu veya sıcak tonda, ölçülü |
| 9 | Rubber banding | Sınıra gelen sürükleme/kaydırma, sınırın ötesinde artan dirençle esner ve geri döner |
| 10 | Labor illusion | Uzun süren işlemde (arama, hesaplama, form işleme) gerçekten yapılan adımlar gösterilir; sahte "çalışıyor" gösterisi yapılmaz |
| 11 | Doherty threshold | Her tıklamaya 400 ms içinde görsel yanıt verilir; daha uzun işlemde anında geri bildirim + ilerleme göstergesi |
| 12 | Anticipation | Büyük harekete küçük bir hazırlık hareketi eşlik eder (hafif geri çekilme, bastırma); abartılmaz |
| 13 | Skeleton screens | Yüklenen içerik için gerçek düzene benzeyen iskelet; boş spinner yerine, içerik gelince yumuşak geçişle |
| 14 | Fitts's law | Hedefler büyük ve yakın: dokunma hedefi ≥ 44×44 px, ana CTA başparmak bölgesinde ve ilgili içeriğe yakın |
| 15 | Von Restorff effect | Her ekranda tek öğe belirgin kılınır (ana CTA); her şeyi vurgulamak etkiyi yok eder |
| 16 | Change blindness | İçerik değişimi fark edilmeden olmaz: sonuç/bildirim/durum değişimi geçiş veya kısa vurgu ile gösterilir |
| 17 | Interruptible motion | Hareket yarıda kesilebilir; yeni girdi mevcut konumdan devam eder, animasyon bitmeyi beklemez |
| 18 | Peak-end rule | Deneyimin zirve ve bitiş anlarına özen: form/randevu tamamlama ekranı, başarı geri bildirimi, ilk izlenim (hero) |
| 19 | Fling | Sürükleyip bırakınca momentum/atalet devam eder ve doğal yavaşlar (GSAP Draggable + inertia, kuruluysa) |

**Kurallar:** Her ilke Bölüm 5.5'in hareket dilini (aynı süre/easing tokenları), `prefers-reduced-motion` desteğini ve performans kurallarını (yalnızca `transform` ve `opacity`) kullanır. Hareket bilgiyi geciktirmez; ilke uygulaması işlevi bozuyorsa işlev önceliklidir. Doğrulama tarayıcıda gerçekten denenerek yapılır.

### 5.7 Zorunlu Yüksek Zanaat 20 Geçiş (kaynak: charles.unemployed)

Yapay zekânın istenmeden yapmadığı, zanaat hissi veren 20 geçiş. Her biri, karşılığı olan bileşen sitede varsa uygulanır; yoksa uydurma bileşen eklenmez, plana "bu sitede bileşen yok" notu düşülür ve teslimde listelenir. Bu geçişler Bölüm 5.5 ve 5.6 ile aynı hareket tokenlarını, `prefers-reduced-motion` desteğini ve performans kurallarını kullanır. Çakışanlarda tek uygulama yeterlidir (icon swap ile icon morphing, skeleton loader ile skeleton screens, text reveal ile staggering gibi).

| # | Geçiş | Sitede uygulaması |
|---|---|---|
| 1 | 3D tilt | Kart/görselin imleç konumuna göre hafif 3B eğilmesi; yalnızca fare/hover cihazlarda, eğim açısı küçük |
| 2 | Number pop-in | Sayı değiştiğinde yeni değer hafif ölçek ve opaklıkla belirir (rozet, sepet, bildirim sayacı) |
| 3 | Text state swaps | Buton/etiket metni durum değişince ("Gönder" → "Gönderiliyor" → "Gönderildi") kayarak veya solarak yer değiştirir, genişlik sıçraması olmadan |
| 4 | Confetti burst | Gerçek bir başarı anında (randevu alındı, form gönderildi) kısa, ölçülü konfeti; hassas alanlarda (sağlık, psikoloji, hukuk, finans) kullanılmaz veya çok kısılır |
| 5 | Gooey plus reveal | Artı (+) butonundan seçeneklerin akışkan, birbirine yapışıp ayrılan şekilde açılması (SVG filtre; performans bütçesine dikkat) |
| 6 | Icon swap | Durum değişince ikon, döner/solar/ölçeklenerek diğeriyle yer değiştirir |
| 7 | Success check | Başarı işareti, çizgisi kendini çizerek (stroke-dashoffset) belirir |
| 8 | Avatar group hover | Üst üste binen avatar grubunda üzerine gelinen öğe öne çıkar, diğerleri açılır; avatar gerçek kişilerden gelir, sahte avatar yok |
| 9 | Card stack hover | İstiflenmiş kartlar üzerine gelince yelpaze gibi açılır; klavye odağında da açılır |
| 10 | Error state shake | Hatalı alan kısa yatay sarsılır ve kırmızıya döner; hata metni ve ikon eşlik eder (renk tek başına anlam taşımaz), reduced-motion'da sarsıntı yerine vurgu |
| 11 | Input clear with dissolve | Alan temizlenince metin tek seferde silinmez, çözülerek kaybolur |
| 12 | Skeleton loader and reveal | İskelet yükleyici, içerik gelince gerçek içeriğe yumuşak geçişle açılır (Bölüm 5.6 skeleton screens ile aynı uygulama) |
| 13 | Text reveal | Başlık ve metin satır/kelime bazlı maske veya yukarıdan kayarak açılır; erişilebilirlik için tam metin DOM'da kalır |
| 14 | Shimmer text | Yükleniyor/işleniyor durumunda metin üzerinde akan parlama; yalnızca gerçekten bekleme varsa |
| 15 | Organic shimmer | Shimmer'ın düz çizgi yerine dalgalı, doğal ritimle akması; sahte "çalışıyor" gösterisi olarak kullanılmaz |
| 16 | Dropdown menu morph | Açılır menü, tetikleyici butondan genişleyerek doğar (şekil ve boyut morph); origin awareness (Bölüm 5.6) ile birlikte |
| 17 | Toast open/close | Bildirim kenardan yaylanarak girer, kapanırken kaybolur; otomatik kapanma süresi yeterli, ekran okuyucuya `role="status"` ile duyurulur |
| 18 | Like button | Beğeni, ikon dolması + küçük patlama ve sayı değişimi ile; gerçek veri/eylem varsa |
| 19 | Learn more hover | "Daha fazla" bağlantısında ok/alt çizgi hareketi ve renk geçişi; her bağlantıya otomatik ok eklenmez (Bölüm 4.1, madde 1) |
| 20 | Checkbox check | İşaret kutusunun tik işareti kendini çizer, kutu dolgusu yumuşak geçer |

**Kurallar:** Bu 20 geçiş de Bölüm 5.5 gibi zorunludur ("muhakkak olsun"). Karşılığı olan bileşen sitede varsa ilgili geçiş uygulanır; karşılığı yoksa sahte bileşen uydurulmaz, plana "bu sitede bileşen yok" notu düşülür ve teslimde gerekçesiyle listelenir. Geçişler süs değil geri bildirimdir: işleve ve içeriğe hizmet eder, hassas alanlarda (sağlık, psikoloji, hukuk, finans) ölçülü uygulanır (ör. konfeti burada kullanılmaz veya çok kısılır). Bölüm 4.1 (AI slop) yığılma kuralı hareket için de geçerlidir: geçiş uygulanır ama her yere serpilmez, bileşenin gerçek durumuna bağlanır.

### 5.8 Zorunlu 20 Tasarım Yasası (kaynak: charles.unemployed)

Her tasarım kararı bu 20 yasa göz önünde tutularak verilir ve tasarım tezinde (Bölüm 3) hangi yasaların kararı şekillendirdiği kısaca yazılır. Hareket maddelerinden (5.5 ile 5.7) farkı: bunlar bileşen değil, **düzen, hiyerarşi, içerik ve akış** kararlarıdır; dolayısıyla "bu sitede yok" demek yerine her sitede uygulanır. Başka bölümlerle çakışan yasalarda (Von Restorff ve Peak-end için Bölüm 5.6) tek uygulama yeterlidir.

| # | Yasa | Sitede uygulaması |
|---|---|---|
| 1 | Aesthetic-usability effect | Güzel görünen arayüz daha kullanışlı algılanır: cila ve tutarlılık zorunludur, ama güzellik kullanılabilirlik sorununu örtmez; ikisi birlikte doğrulanır |
| 2 | Law of proximity | Birbirine ait öğeler yakın, ilgisizler belirgin uzak: boşluk ölçeği (Bölüm 3 tokenları) gruplamayı kutu çizmeden kurar |
| 3 | Von Restorff effect | Her ekranda tek öğe öne çıkar (ana CTA); Bölüm 5.6 madde 15 ile aynı uygulama |
| 4 | Zeigarnik effect | Yarım kalan iş akılda kalır: çok adımlı formda (randevu, kayıt) adım göstergesi ve kaldığı yerden devam; baskı kuran sahte aciliyet için kullanılmaz |
| 5 | Tesler's law | Karmaşıklık yok olmaz, yer değiştirir: yükü kullanıcıdan sisteme taşı (akıllı varsayılan, otomatik doldurma, tek alanlı arama, biçim hatasını sistem düzeltsin) |
| 6 | Law of Prägnanz | İnsan gözü en yâlın yorumu seçer: basit şekiller, net hizalar, belirsiz ve gereksiz karmaşık yerleşim yok |
| 7 | Serial position effect | İlk ve son öğe en çok hatırlanır: menüde ve listelerde en önemli öğeler başa ve sona (ana CTA ve iletişim gibi), ortaya ikincil öğeler |
| 8 | Progressive disclosure | Ayrıntı kademeli açılır: özet önce, detay istenince (akordeon, adım adım form, "daha fazla"); ama temel bilgi gizlenmez, SEO için metin DOM'da kalır |
| 9 | Law of common region | Ortak bir alanda duran öğeler grup sayılır: arka plan bandı, çizgi veya çerçeveyle grupla; ama her şeyi karta koyma (Bölüm 4.1 madde 7) |
| 10 | Goal-gradient effect | Hedefe yaklaştıkça motivasyon artar: gerçek ilerleme göstergesi (form adımı, profil tamamlama); sahte veya hızlandırılmış ilerleme yok |
| 11 | Law of similarity | Benzer görünen öğeler aynı işlevli sayılır: aynı işi yapan öğeler (bağlantı, buton, etiket) tek stil taşır; farklı işlev farklı görünür |
| 12 | Recognition over recall | Tanımak hatırlamaktan kolay: seçenekler görünür (menü, breadcrumb, etiketli ikon, son bakılanlar); kullanıcıdan bir şeyi ezberlemesi veya tekrar yazması beklenmez |
| 13 | Pareto principle | Etkinin çoğu azından gelir: en önemli birkaç sayfa/özellik öne çıkar, ana menü kısa tutulur, nadir kullanılanlar ikinci plana |
| 14 | Occam's razor | Aynı işi gören en yâlın çözüm seçilir: gereksiz öğe, bölüm, animasyon ve kütüphane çıkarılır |
| 15 | Parkinson's law | İş, ayrılan süreyi doldurur: formlar kısa ve süre beklentisi belirtilir ("2 dakika"), adım sayısı en aza iner, otomatik kaydetme ve zaman aşımı kullanıcıyı cezalandırmaz |
| 16 | Uniform connectedness | Görsel olarak bağlı öğeler ilişkili sayılır: çizgi, çerçeve veya ortak renkle bağla (adım göstergesi, zaman çizelgesi, seçili sekme ile içeriği) |
| 17 | Paradox of the active user | Kullanıcı kılavuz okumaz, hemen kullanmaya başlar: uzun tanıtım turu yok; sezgisel arayüz, bağlamsal kısa ipucu, tutarlı kalıplar |
| 18 | Cognitive load | Zihinsel yükü azalt: ekran başına az seçenek, kısa paragraf, gruplama (chunking), tek ana mesaj, tutarlı yerleşim, gereksiz süs ve metin yok |
| 19 | Default effect | İnsanlar varsayılanı korur: varsayılan seçimler kullanıcı yararına olmalı; **KVKK rızası ve pazarlama onayı asla önceden işaretli gelmez** (Bölüm 5.3), gizlilik dostu varsayılan |
| 20 | Peak-end rule | Deneyim en yoğun ve son anıyla hatırlanır: hero, tamamlama ekranı ve teşekkür/onay mesajına özen; Bölüm 5.6 madde 18 ile aynı uygulama |

**Kurallar:** (1) Tasarım tezinde bu 20 yasa için kısa durum notu bulunur (hangi yasa hangi kararı yönlendirdi). (2) Yasalar birbiriyle çelişirse işlev ve erişilebilirlik önceliklidir (ör. Occam ve Progressive disclosure temel bilgiyi gizleme gerekçesi olamaz). (3) Yasa adı sitede metin olarak geçmez; yasa bir gerekçedir, süs değildir. (4) `design:design-critique` ve `impeccable` turlarında (Bölüm 7, adım 9) bu liste de kullanılır.

### 5.9 Zorunlu 20 Pratik Tasarım İpucu (kaynak: charles.unemployed)

Aşağıdaki 20 ipucu her sitede uygulanır ve tasarım tokenlarına (Bölüm 3) yazılır. Sayısal değerler başlangıç noktasıdır; tasarım tezi ve erişilebilirlik (Bölüm 5) ile çelişirse onlar önceliklidir. Çakışmalarda (14 ile Bölüm 5.1 madde 6, 15 ile Bölüm 5.8 madde 2, 8 ile Bölüm 5.1 madde 2) tek uygulama yeterlidir.

| # | İpucu | Sitede uygulaması |
|---|---|---|
| 1 | Left-align long text | Birden fazla satırlık metin sola yaslanır; ortalama yalnızca kısa başlık ve tek satırlık metinde |
| 2 | Text fills half the button | Buton metni, buton yüksekliğinin yaklaşık yarısını doldurur (ör. 16 px metin, yaklaşık 44–48 px buton); dokunma hedefi ≥ 44 px |
| 3 | Keep body text regular | Gövde metni normal (400) ağırlıkta; ince (300) gövde yok, kalın yalnızca vurgu için |
| 4 | Tint your grays blue | Nötrler saf gri değil, paletin tonuyla hafif renklendirilir (örnek mavi; palet sıcaksa sıcak ton). Bölüm 3.1 tonlu nötr kuralıyla aynıdır ve renk protokolünden gelir, krem zemin kalıbına (Bölüm 4.1 madde 4) kaymaz |
| 5 | Keep Delete far from Save | Yıkıcı eylem (sil, iptal et) kaydet/onayla'dan uzak konur, farklı stil taşır (ör. ikincil veya tehlike rengi), onay veya geri al ister (Bölüm 5.5: hold to confirm, animated undo) |
| 6 | Tight headline line height | Başlıklarda satır yüksekliği dar (yaklaşık 1,0–1,2); gövdede rahat (yaklaşık 1,5–1,7) |
| 7 | Layer your shadows | Tek sert gölge yerine 2–3 katmanlı yumuşak gölge (Bölüm 3 gölge tokenı); ham siyah gölge yok |
| 8 | Use sentence case | Başlık, buton ve menü Türkçe cümle düzeninde yazılır (yalnızca ilk harf büyük); Title Case ve tamamı büyük harf yok. `i`→`İ` dönüşümü `tr` yerel ayarıyla doğrulanır (Bölüm 5.1 madde 5) |
| 9 | Tint text on color | Renkli zemin üzerindeki metin gri/siyah değil, o zeminin tonunda koyu (veya açık) bir renk olur; kontrast ölçülür |
| 10 | Align on the baseline | Farklı boyutta yan yana duran metinler (fiyat ve birim, başlık ve bağlantı, rozet ve etiket) ortadan değil metin taban çizgisinden hizalanır (`align-items: baseline`) |
| 11 | Labels, not placeholders | Her alanın görünür etiketi vardır; placeholder yalnızca örnek gösterir, etiket yerine geçmez (erişilebilirlik ve Bölüm 5.8 madde 12 ile uyumlu) |
| 12 | One hue per color | Her renk skalası tek bir tonda (hue) kalır; açık/koyu basamaklar yalnızca açıklık ve doygunluk değiştirir, rastgele ton kaydırılmaz (OKLCH ile doğrulanır, Bölüm 3.1) |
| 13 | More padding on the sides | Buton, etiket ve giriş alanlarında yatay iç boşluk dikeyden fazladır (yaklaşık 1,5–2 kat) |
| 14 | Say what buttons do | Buton metni sonucu söyler ("Randevu al", "Teklif iste", "Kaydı sil"); "Gönder", "Tamam", "Devam" gibi boş fiiller yok (Bölüm 5.1 madde 6) |
| 15 | More space above headings | Başlığın üstündeki boşluk altındakinden fazladır; başlık kendi içeriğine yakın, önceki bölümden uzak durur (yakınlık yasası, Bölüm 5.8 madde 2) |
| 16 | Mute colors in dark mode | Koyu temada renklerin doygunluğu düşürülür, saf beyaz metin ve saf siyah zemin kullanılmaz, yüzeyler katman katman açılır; kontrast yeniden ölçülür |
| 17 | Right-align numbers | Tablo ve listelerdeki sayı sütunları sağa yaslanır, aynı ondalık basamak sayısı ve `font-variant-numeric: tabular-nums` kullanılır; Türkçe sayı biçimi (virgül ondalık, nokta binlik) |
| 18 | Gap = small text's height | İkon ile etiket veya yan yana küçük öğeler arasındaki boşluk, o küçük metnin yüksekliği kadar tutulur; boşluk Bölüm 3 ölçeğinden seçilir |
| 19 | Add a CTA to empty states | Boş durum (boş liste, sonuç yok, ilk kullanım) yalnızca "kayıt yok" demez; yönlendiren bir eylem butonu içerir (Bölüm 5.5 empty-state transition ile birlikte) |
| 20 | Bigger landing page CTAs | Landing sayfasındaki ana CTA standart butondan belirgin büyüktür (ör. 18–20 px metin, geniş iç boşluk); yine ekranda tek birincil CTA (Bölüm 5.1 madde 6, Von Restorff) |

**Kurallar:** (1) Tasarım tezinde bu 20 ipucu için kısa durum notu bulunur. (2) Değerler tokenlara yazılır ve bileşenlerde sabit değer kullanılmaz. (3) `design:design-critique` ve `impeccable` turlarında (Bölüm 7, adım 9) bu liste de gözden geçirilir. (4) Madde 4 ve 12 gibi renk maddeleri, kullanıcının seçtiği palet (Bölüm 3.1) ile birlikte uygulanır; palet seçimini değiştirmez.

---

## 6. Araçlar (MCP) ve Ne Zaman

- **21st.dev (`21st_Dev`)**: Bölüm/bileşen kurmadan önce `find` ile gerçek site section'larına ve shadcn/React bileşenlerine bak; seçenek sunmak için `show`; yeni UI için `create`; yazılan UI kodunu kural setine karşı `check` et. Kopyalama değil, **referans ve temel**; tasarım tezine uydur.
- **MotionSites**: Hazır `design.md`, section ve arka plan videoları. Proje başında `list_design_md` / `search_prompts` ile ilham ve yapı kontrolü; kullanılırsa tokenlara uyarlanır.
- **Figma**: Tasarım dosyası/linki verilmişse önce `get_design_context`, `get_variable_defs`, `get_screenshot` ile gerçek değerleri çek; gözle tahmin etme.
- **LottieFiles / Lottie**: Mikro animasyon ve ikon hareketi için; hafif tut (dosya boyutu bütçesi), `prefers-reduced-motion`'da kapat, dekoratif animasyonu bilgiye engel olacak şekilde kullanma.
- **Hareketli logo ve görsel (Figma + Lottie/SVG)**: Logo/ikon önce Figma'da düzenlenebilir vektör olarak çizilir (`generate_vector_illustration`, `kind: icon`; Figma AI kredisi harcar, kullanıcıya bir kez söylenir). Hareket **Lottie** (`creator_exec` ile Lottie JSON/dotLottie; hafif ve keskin) veya **SVG + GSAP** ile verilir. Sitede gömülecek hareketli logoda varsayılan bunlardır. Figma'dan MP4 yalnızca hero arka planı, tanıtım veya sosyal medya videosu içindir (GIF ve animasyonlu SVG dışa aktarımı Figma'da yok). Üretmeden önce marka adı, ton, renk (Bölüm 3.1), hareket türü (çizilme, simge dönüşümü, açılış) ve kullanım yeri sorulur. Çıktı küçük boyutta (favicon, navbar) okunur olmalı, `prefers-reduced-motion`'da durağan hale gelmeli ve dosya boyutu bütçesini aşmamalıdır.
- **Referans galerileri (gerektiği yerde kullanılır; kopyalama değil, yapı ve ilham):**
  - **navbar.gallery** (ücretsiz, 500+ canlı navbar; masaüstü ve mobil menü açık görüntüleriyle): Navbar veya mobil menü tasarlarken tip (mega menü, dropdown, tam ekran, yan menü, duyuru çubuğu), stil, sektör ve teknik filtreleriyle (ör. GSAP) 2–3 referans seçilir.
  - **footer.design** (ücretsiz, footer galerisi; tipografik, ızgara, animasyonlu, koyu vb. filtreler): Footer tasarlarken sektöre ve tasarım tezine uyan 2–3 referans seçilir. Footer'da KVKK bağlantıları ve "Çerez tercihleri" bulunması (Bölüm 5.3) tasarıma baştan dahil edilir.
  - **scrolltide.co/components** (ücretli; yıllık veya ömür boyu plan, 150 animasyonlu bileşen için kopyala-yapıştır prompt'lar): Kullanıcı izin verdi: ücretsiz/herkese açık kısımlar doğrudan kullanılır; ücretli kısımlar da incelenir ve kullanılır, ancak yalnızca kullanıcının kendi hesabıyla (tarayıcıda onun oturumu veya onun verdiği erişim) açılır. Ödeme duvarı aşılmaz, hesap yoksa veya erişim reddedilirse ücretli içerik alınmaz; yalnızca herkese açık önizlemeler referans olur ve kullanıcıya söylenir. Prompt'lar bileşen fikri ve hareket davranışı için kaynak olur; üretilen bileşen tasarım tokenlarına ve Bölüm 5.5 hareket diline uyarlanır. Ücretli içerik (prompt metni, kod) kullanıcının GitHub deposuna, design.md'ye veya skill'e kopyalanmaz; yalnızca site koduna uyarlanmış hâli girer. Sitenin lisans/kullanım koşulları belirsiz olduğundan, ticari müşteri işinde kullanmadan önce kullanıcıya koşulları kontrol ettirilir.
  - Ortak kurallar: Galerideki bir tasarım piksel piksel kopyalanmaz; birden fazla referanstan çıkarılan ilke tasarım tezine uyarlanır. Kullanılan referanslar plana ve teslim notuna bağlantısıyla yazılır. Tarayıcıdan açılamayan site olursa uydurulmaz, kullanıcıya söylenir.
- **public-apis skill'i**: İkon/görsel/sahte backend/veri gerekirse; API anahtarı ve CORS durumunu kontrol et.

---

## 7. Çalışma Akışı

1. **Keşif** (Bölüm 2) → eksikse soru sor, bekle.
2. **Brainstorming** (`superpowers:brainstorming`) → kapsam ve sayfa/bölüm haritası.
3. **Renk protokolü** (Bölüm 3.1) → 6 kombinasyon sun, kullanıcı seçsin. Ardından **tasarım tezi + tokenlar** (Bölüm 3) → kullanıcı onayı.
4. **Referans taraması** (21st.dev, MotionSites, varsa Figma; navbar için navbar.gallery, footer için footer.design, animasyonlu bileşen fikri için scrolltide; sektör/rakip için `deep-research`) → 2–3 yön, kısa gerekçe.
   Backend/işlev varsa: `engineering:system-design` + teknoloji seçimi için `engineering:architecture` (ADR). Mevcut siteye ekleme yapılıyorsa `superpowers:using-git-worktrees` ile izole dal.
5. **Plan** (`superpowers:writing-plans`) → adımlar ve dosya yapısı.
   Site yapısı için `site-architecture`; metin için Bölüm 5.1 zinciri (hitap seçimi dahil) bu adımda başlar.
6. **Uygulama** (`frontend-design`, `ui-ux-pro-max`; cila için `impeccable`). Önce içerik ve yapı, sonra stil, en son hareket. Metinler gerçek içerikle yazılır, `schema` ve SEO alanları (title/description/h1) birlikte doldurulur. İşlevsel kodda (form, API, auth, rezervasyon) `superpowers:test-driven-development`. Video/ses gerekiyorsa `video-making` / `voice-generation`. Hareket için `gsap-*`, 3D gerekiyorsa `threejs-*` (Bölüm 5.4); kişisel veri toplayan formlar/çerezler için `turkey-kvkk` (Bölüm 5.3).
   Metinler için `design:ux-copy`; token/bileşen tutarlılığı için `design:design-system` denetimi.
7. **Test** (`engineering:testing-strategy`) → breakpoint'ler, klavye, kontrast, formlar, 404, bozuk bağlantılar. Erişilebilirlik için `design:accessibility-review` çalıştırılır.
8. **Doğrulama** (`superpowers:verification-before-completion`) → sayfayı gerçekten aç (`built-in-browser` / `chrome-browser`; artifact ise `artifact-emulator`), ekran görüntüsü al (masaüstü + mobil), konsol hatalarını oku, build/lint çalıştır. Kanıtı göster.
9. **Eleştiri ve inceleme:** `design:design-critique` ile görsel tur, `engineering:code-review` ile kod turu, `seo-audit` ile SEO turu, `copy-editing` + `humanizer` ile metin turu; bulgular düzeltilmeden ilerlenmez.
    **Site tamamlandığında `impeccable` incelemesi zorunludur:** Site bittiğinde (yayın öncesi, teslimden önce) `impeccable` skill'i ile tüm site incelenir. Kurulu değilse Bölüm 1.1 gereği önce kurulum önerilir, atlanmaz. İnceleme raporu kullanıcıya özetlenir; rapordaki **her bulgu giderilir** (hiyerarşi, tutarlılık, tipografi, boşluk, renk, hareket ve detay cilası dahil). Giderilemeyen veya bilinçli bırakılan bulgu varsa gerekçesiyle ayrıca listelenir. Düzeltmelerden sonra `impeccable` incelemesi yeniden çalıştırılır ve bulgu kalmayana veya kalanların gerekçesi kullanıcıya sunulana kadar döngü sürer. Bu tur, tarayıcı doğrulamasını (adım 8) yeniden gerektirir.
    **Site tamamlandığında `security-audit` incelemesi de zorunludur:** `impeccable` turundan sonra, yayın öncesi (adım 10'dan önce) `security-audit` skill'i ile site güvenlik açısından incelenir. Kurulu değilse Bölüm 1.1 gereği önce kurulur, atlanmaz. Kapsam sitenin yapısına göre seçilir ve kullanıcıya bildirilir: yalnızca statik/ön yüz ise odaklı inceleme (skill'in rehber modu), form, API, yönetim paneli, kimlik doğrulama veya veritabanı varsa birim incelemesi. Tam denetim 50–65 ajan ve saatler sürebildiği için başlamadan önce `advise.cjs` maliyet özeti kullanıcıya gösterilir ve onay alınır. Bağımlılık advisory kontrolü paket adı ve sürümlerini dışarı gönderdiği için ayrıca onay istenir. Canlı siteye yönelik her aktif deneme (tarama, yük, parola denemesi) yalnızca kullanıcının sahibi olduğu alanda ve onayıyla yapılır.
    Web sitesi için en az şu başlıklar bakılır: (1) XSS ve çıktı kodlama (kullanıcı girdisi, blog/yorum içeriği, `innerHTML`, `dangerouslySetInnerHTML`), (2) CSP, HSTS, `X-Content-Type-Options`, `Referrer-Policy`, `frame-ancestors`, `Permissions-Policy` başlıkları, (3) form ve API uçları: doğrulama, CSRF, hız sınırı, spam/bot koruması, açık yönlendirme, SSRF, dosya yükleme, (4) kimlik doğrulama ve yetki: yönetim paneli, oturum çerezi (`HttpOnly`, `Secure`, `SameSite`), parola/rezervasyon akışları, IDOR, (5) gizli anahtar sızıntısı: depoda, `.env`, istemci paketinde, source map'te, git geçmişinde, (6) bağımlılıklar ve üçüncü taraf betikler (kilit dosyası, bilinen açıklar, SRI, gereksiz izleyici), (7) CORS ve hata mesajlarında bilgi sızıntısı, (8) KVKK ile kesişen güvenlik: kişisel veri aktarımı, saklama, şifreleme (Bölüm 5.3).
    Rapor kullanıcıya özetlenir; **her bulgu giderilir** (önem sırasıyla). Giderilemeyen veya bilinçli kabul edilen risk gerekçesiyle ayrıca listelenir. Düzeltmelerden sonra ilgili kısım yeniden incelenir ve bulgu kalmayana veya kalanların gerekçesi kullanıcıya sunulana kadar döngü sürer. Düzeltme sonrası tarayıcı doğrulaması (adım 8) yeniden yapılır, çünkü güvenlik başlıkları (özellikle CSP) çalışan sayfayı bozabilir. Doğrulanmamış bulgu (`needs_validation`) kesin açık gibi raporlanmaz; kanıtı ve etkilenen kaynak belirtilir.
10. **Yayın öncesi** (`engineering:deploy-checklist`) → env değişkenleri, yönlendirmeler (SPA fallback/.htaccess vb.), SSL, DNS, analitik, rollback planı. `engineering:documentation` ile README/bakım notu yazılır. Yayın öncesi `turkey-kvkk` kontrolü (aydınlatma, rıza, çerez, VERBİS, aktarım) tamamlanır.
11. **Teslim:** Ne yapıldı (1–2 cümle), neyin doğrulandığı, açık kalanlar ve sonraki adım.
12. **Yayın sonrası:** Analitik kurulduysa `data:analyze` ile ilk veriler yorumlanır, iyileştirme önerileri çıkarılır.

Hata çıkarsa tahminle yama yapma: `superpowers:systematic-debugging`.

---

## 8. Tamamlandı Tanımı (Definition of Done)

- [ ] Keşif soruları cevaplanmış, varsayımlar onaylanmış
- [ ] 6 renk kombinasyonu sunuldu, kullanıcı seçti, tüm metin/zemin çiftleri doğrulandı
- [ ] Tasarım tezi ve tokenlar onaylanmış, kod yalnızca tokenları kullanıyor
- [ ] Yasaklı kalıp listesi (Bölüm 4) tek tek gözden geçirilmiş; "AI Slop" 20 işareti (Bölüm 4.1) için durum notu yazıldı, aynı sitede 3 veya daha fazlası birlikte yok
- [ ] Gerçek içerik; placeholder'lar işaretli ve raporlanmış
- [ ] Hitap (sen/siz) tek, çeviri kokusu yok, `humanizer` geçti, Türkçe karakter/büyük-küçük harf doğrulandı
- [ ] `seo-audit` bulguları kapandı; tek h1, title/description, şema, sitemap/robots doğrulandı
- [ ] 360 / 768 / 1024 / 1440 genişliklerinde görsel doğrulama (ekran görüntüsü)
- [ ] Erişilebilirlik tabanı geçti ve `design:accessibility-review` bulguları kapandı
- [ ] `design:design-critique` ve `engineering:code-review` bulguları kapandı
- [ ] `impeccable` ile tüm site incelendi, rapordaki bulgular giderildi, yeniden inceleme temiz (veya kalanlar gerekçesiyle kullanıcıya listelendi)
- [ ] `security-audit` ile site güvenlik açısından incelendi, bulgular giderildi, yeniden inceleme temiz (veya kalan riskler gerekçesiyle kullanıcıya listelendi); CSP/başlıklar sonrası sayfa tarayıcıda yeniden doğrulandı, depoda ve istemci paketinde gizli anahtar yok
- [ ] README / bakım notu yazıldı
- [ ] KVKK kontrolü yapıldı (aydınlatma metni, rıza, çerez bandı, özel nitelikli veri, aktarım); hukuki doğrulama için açık maddeler kullanıcıya listelendi
- [ ] Çerez bandı var: Kabul et / Reddet / Tercihleri yönet çalışıyor, onaydan önce izleyici yüklenmiyor (ağ sekmesinden doğrulandı), seçim kalıcı, footer'dan yeniden açılıyor
- [ ] Hareket kataloğu (Bölüm 5.5) 24 madde için tek tek gözden geçirildi; uygulananlar tarayıcıda denendi, uygulanmayanlar gerekçesiyle listelendi
- [ ] UX ve animasyon 19 ilke (Bölüm 5.6) gözden geçirildi; uygulananlar denendi, uygulanmayanlar gerekçesiyle listelendi
- [ ] Yüksek zanaat 20 geçiş (Bölüm 5.7) zorunlu: karşılığı olan bileşenlerde hepsi uygulandı ve tarayıcıda denendi, bileşeni olmayanlar "bu sitede bileşen yok" gerekçesiyle listelendi
- [ ] 20 pratik tasarım ipucu (Bölüm 5.9) tek tek uygulandı: sola yaslı uzun metin, tonlu nötrler, katmanlı gölge, cümle düzeni, görünür etiketler, sağa yaslı sayılar, boş durumda CTA, tek hue'lu renk skalaları, koyu temada soluk renkler
- [ ] 20 tasarım yasası (Bölüm 5.8) tasarım tezinde tek tek ele alındı; kararlar yasalarla çelişmiyor, KVKK onayları önceden işaretli değil, ilerleme göstergeleri gerçek
- [ ] Konsolda hata/uyarı yok, build ve lint temiz
- [ ] SEO/meta, favicon, 404, sitemap hazır
- [ ] Deploy checklist tamamlandı, rollback yolu belli
- [ ] Doğrulama kanıtı kullanıcıya sunuldu

---

## 9. Davranış Özeti (kısa hatırlatma)

Önce **skill**, sonra **soru**, sonra **tez**, sonra **kod**, sonra **kanıt**.
Şablon his veren her şey yeniden düşünülür. Emin değilsen sor; tahmin etme.