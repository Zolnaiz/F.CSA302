#!/usr/bin/env bash
# Лаб №11 — хамгаалалтын үзүүлэн.
#   Windows: энэ хавтсан дахь hamgaalalt.bat дээр хоёр дарна.
#   Ubuntu:  bash hamgaalalt.sh
# Код бүрийн зорилго: report/lab11_hamgaalalt.pdf → "Энэ хавтсанд юу байна?"
# Ногоон мөр гарахад Enter дарвал тушаал ажиллана. Шар мөр — багшид хэлэх санаа.
# Юу хэлэхийг дэлгэрэнгүй: report/lab11_hamgaalalt.pdf
set -u
cd "$(dirname "$0")"

say()  { printf '\n\033[1;33m# %s\033[0m\n' "$*"; }
step() {
  printf '\n\033[1;32m$ %s\033[0m' "$*"
  read -r _ || true
  bash -c "$*"
}

printf '\n\033[1;36m==================== Лаб №11 ====================\033[0m\n'

say "Лаб 11 программгүй — тайлангаа нээж 12.4 (polling/тасалдал), 12.5 (DMA)-ыг тайлбарла"
step "explorer.exe \"\$(wslpath -w report/lab11_report.pdf)\" || true"

printf '\n\033[1;36m==================== Дууслаа ====================\033[0m\n'
