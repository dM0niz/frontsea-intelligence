#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

required=(
  "index.html"
  "privacy/index.html"
  "CNAME"
  "gps/terms/index.html"
  "gps/privacy/index.html"
  "pt/gps/terms/index.html"
  "pt/gps/privacy/index.html"
  "visus/privacy/index.html"
  "pt/visus/privacy/index.html"
)

for file in "${required[@]}"; do
  if [[ ! -f "$file" ]]; then
    echo "Missing required page: $file" >&2
    exit 1
  fi
done

if ! grep -q "Privacy Policy" privacy/index.html; then
  echo "privacy/index.html does not contain expected Privacy Policy heading" >&2
  exit 1
fi

if ! grep -q "DRAFT" privacy/index.html && ! grep -q "Draft" privacy/index.html; then
  echo "privacy/index.html is missing draft legal-review notice" >&2
  exit 1
fi

new_pages=(
  "gps/terms/index.html"
  "gps/privacy/index.html"
  "pt/gps/terms/index.html"
  "pt/gps/privacy/index.html"
)

for file in "${new_pages[@]}"; do
  if grep -q '\[REVISÃO JURÍDICA' "$file"; then
    echo "$file still contains leftover [REVISÃO JURÍDICA text" >&2
    exit 1
  fi
  if grep -q 'AAAA-MM-DD' "$file"; then
    echo "$file still contains leftover AAAA-MM-DD placeholder text" >&2
    exit 1
  fi
  if grep -q '\[CONFIRM' "$file"; then
    echo "$file still contains leftover [CONFIRM placeholder text" >&2
    exit 1
  fi
  if grep -q '\[CONFIRMAR' "$file"; then
    echo "$file still contains leftover [CONFIRMAR placeholder text" >&2
    exit 1
  fi
  if grep -q 'Draft note' "$file"; then
    echo "$file still contains leftover Draft note text" >&2
    exit 1
  fi
  if grep -q 'Nota de rascunho' "$file"; then
    echo "$file still contains leftover Nota de rascunho text" >&2
    exit 1
  fi
  if ! grep -q '2026-11-21' "$file"; then
    echo "$file does not contain the publication date 2026-11-21" >&2
    exit 1
  fi
done

visus_pages=(
  "visus/privacy/index.html"
  "pt/visus/privacy/index.html"
)

for file in "${visus_pages[@]}"; do
  if grep -q '\[REVISÃO JURÍDICA' "$file"; then
    echo "$file still contains leftover [REVISÃO JURÍDICA text" >&2
    exit 1
  fi
  if grep -q 'AAAA-MM-DD' "$file"; then
    echo "$file still contains leftover AAAA-MM-DD placeholder text" >&2
    exit 1
  fi
  if grep -q '\[CONFIRM' "$file"; then
    echo "$file still contains leftover [CONFIRM placeholder text" >&2
    exit 1
  fi
  if grep -q '\[CONFIRMAR' "$file"; then
    echo "$file still contains leftover [CONFIRMAR placeholder text" >&2
    exit 1
  fi
  if grep -q 'Draft note' "$file"; then
    echo "$file still contains leftover Draft note text" >&2
    exit 1
  fi
  if grep -q 'Nota de rascunho' "$file"; then
    echo "$file still contains leftover Nota de rascunho text" >&2
    exit 1
  fi
  if grep -qE '\(when published\)|\(quando publicada\)' "$file"; then
    echo "$file still contains (when published) or (quando publicada) placeholder wording" >&2
    exit 1
  fi
  if ! grep -q '2026-12-25' "$file"; then
    echo "$file does not contain the publication date 2026-12-25" >&2
    exit 1
  fi
  if ! grep -q 'com.frontsea.visus' "$file"; then
    echo "$file does not contain package id com.frontsea.visus" >&2
    exit 1
  fi
  if ! grep -q '16' "$file"; then
    echo "$file does not contain minimum age 16" >&2
    exit 1
  fi
done

echo "Page check passed: index.html, privacy/index.html, GPS Logger terms/privacy pages, and VISUS AI Free privacy pages present."
