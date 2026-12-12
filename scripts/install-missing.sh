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
