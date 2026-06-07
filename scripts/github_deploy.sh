#!/usr/bin/env bash
# edantebishop hesabıyla GitHub'a push ve Pages ayarı
set -euo pipefail
cd "$(dirname "$0")/.."

OWNER="edantebishop"
REPO="titanic-analiz-raporu"
REMOTE="https://github.com/${OWNER}/${REPO}.git"

ACTIVE_USER=$(gh api user --jq .login 2>/dev/null || echo "none")
if [ "$ACTIVE_USER" != "$OWNER" ]; then
  echo "Hata: gh aktif hesap '$ACTIVE_USER' — '$OWNER' olmalı."
  echo "Çözüm: gh auth login  (edantebishop / 24litt002@istanbulticaret.edu.tr)"
  exit 1
fi

if ! gh repo view "${OWNER}/${REPO}" &>/dev/null; then
  gh repo create "${REPO}" --public --source=. --remote=origin --description "Titanic veri analizi raporu — GitHub Pages"
else
  git remote remove origin 2>/dev/null || true
  git remote add origin "$REMOTE"
fi

git push -u origin main

gh api "repos/${OWNER}/${REPO}/pages" \
  -X POST \
  -f "build_type=legacy" \
  -f "source[branch]=main" \
  -f "source[path]=/docs" 2>/dev/null || \
gh api "repos/${OWNER}/${REPO}/pages" \
  -X PUT \
  -f "build_type=legacy" \
  -f "source[branch]=main" \
  -f "source[path]=/docs"

echo ""
echo "Depo:  https://github.com/${OWNER}/${REPO}"
echo "Rapor: https://${OWNER}.github.io/${REPO}/"
echo "Özet:  https://${OWNER}.github.io/${REPO}/ozet/"
