#!/usr/bin/env bash
# Лаб №3 — хамгаалалтын үзүүлэн.
#   Windows: энэ хавтсан дахь hamgaalalt.bat дээр хоёр дарна.
#   Ubuntu:  bash hamgaalalt.sh
# Код бүрийн зорилго: report/lab3_hamgaalalt.pdf → "Энэ хавтсанд юу байна?"
# Ногоон мөр гарахад Enter дарвал тушаал ажиллана. Шар мөр — багшид хэлэх санаа.
# Юу хэлэхийг дэлгэрэнгүй: report/lab3_hamgaalalt.pdf
set -u
cd "$(dirname "$0")"
trap 'make -s clean 2>/dev/null' EXIT   # дуусахад хөрвүүлсэн программыг цэвэрлэнэ

say()  { printf '\n\033[1;33m# %s\033[0m\n' "$*"; }
step() {
  printf '\n\033[1;32m$ %s\033[0m' "$*"
  read -r _ || true
  bash -c "$*"
}

printf '\n\033[1;36m==================== Лаб №3 ====================\033[0m\n'

make -s
say "fork() — хүү процесс Collatz дарааллыг хэвлэнэ, эцэг нь дуустал хүлээнэ"
step "./collatz 35"
say "Энэ удаад хүү дундын санах ойд бичсэн, эцэг нь уншиж хэвлэв"
step "./collatz_shm 35"
say "Команд хэр удсаныг хэмжинэ — хүү эхэлсэн цагаа pipe-аар эцэгтээ өгнө"
step "./time_pipe sleep 1; ./time_shm ls > /dev/null"
say "300–5000 процессын дугаарыг битээр удирдана: 1 = ашиглагдаж байгаа, 0 = чөлөөтэй"
step "./pid_manager"
say "Z / <defunct> — zombie: хүү дууссан ч эцэг нь wait() хийгээгүй"
step "timeout 4 ./zombie"

printf '\n\033[1;36m==================== Дууслаа ====================\033[0m\n'
