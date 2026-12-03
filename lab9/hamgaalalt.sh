#!/usr/bin/env bash
# Лаб №9 — хамгаалалтын үзүүлэн.
#   Windows: энэ хавтсан дахь hamgaalalt.bat дээр хоёр дарна.
#   Ubuntu:  bash hamgaalalt.sh
# Код бүрийн зорилго: report/lab9_hamgaalalt.pdf → "Энэ хавтсанд юу байна?"
# Ногоон мөр гарахад Enter дарвал тушаал ажиллана. Шар мөр — багшид хэлэх санаа.
# Юу хэлэхийг дэлгэрэнгүй: report/lab9_hamgaalalt.pdf
set -u
cd "$(dirname "$0")"
trap 'make -s clean 2>/dev/null' EXIT   # дуусахад хөрвүүлсэн программыг цэвэрлэнэ

say()  { printf '\n\033[1;33m# %s\033[0m\n' "$*"; }
step() {
  printf '\n\033[1;32m$ %s\033[0m' "$*"
  read -r _ || true
  bash -c "$*"
}

printf '\n\033[1;36m==================== Лаб №9 ====================\033[0m\n'

make -s
say "Номын жишээ дараалал, 3 фрэйм — FIFO, LRU, OPT хэдэн page fault гаргах вэ"
step "./page_replace 3 -r '7 0 1 2 0 3 0 4 2 3 0 3 2 1 2 0 1 7 0 1'"
say "FIFO 15, LRU 12, OPT 9 — номын хариутай яг таарч байна"
step "./page_replace 3"
say "Санамсаргүй дараалал: OPT үргэлж хамгийн цөөн, LRU ихэнхдээ FIFO-оос сайн"
step "./page_replace 3 -r '1 2 3 4 1 2 5 1 2 3 4 5' | grep FIFO; ./page_replace 4 -r '1 2 3 4 1 2 5 1 2 3 4 5' | grep FIFO"
say "Belady: FIFO-д фрэйм нэмэхэд fault 9 → 10 болж ӨССӨН"
step "python3 vmcalc.py"
say "Тайлангийн 10.4–10.9-ийн тооцоог шалгасан"

printf '\n\033[1;36m==================== Дууслаа ====================\033[0m\n'
