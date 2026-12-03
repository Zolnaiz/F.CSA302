#!/usr/bin/env bash
# Лаб №12 — хамгаалалтын үзүүлэн.
#   Windows: энэ хавтсан дахь hamgaalalt.bat дээр хоёр дарна.
#   Ubuntu:  bash hamgaalalt.sh
# Код бүрийн зорилго: report/lab12_hamgaalalt.pdf → "Энэ хавтсанд юу байна?"
# Ногоон мөр гарахад Enter дарвал тушаал ажиллана. Шар мөр — багшид хэлэх санаа.
# Юу хэлэхийг дэлгэрэнгүй: report/lab12_hamgaalalt.pdf
set -u
cd "$(dirname "$0")"

say()  { printf '\n\033[1;33m# %s\033[0m\n' "$*"; }
step() {
  printf '\n\033[1;32m$ %s\033[0m' "$*"
  read -r _ || true
  bash -c "$*"
}

printf '\n\033[1;36m==================== Лаб №12 ====================\033[0m\n'

say "Лаб 12 программгүй — тайлангаа нээж 13.7 (chmod 604 / ACL), 13.5 (open/close)-ыг тайлбарла"
step "explorer.exe \"\$(wslpath -w report/lab12_report.pdf)\" || true"
say "Хүсвэл эрхийг жишээгээр: эзэмшигч rw, групп r, бусад эрхгүй"
step "touch /tmp/f && chmod 640 /tmp/f && ls -l /tmp/f"

printf '\n\033[1;36m==================== Дууслаа ====================\033[0m\n'
