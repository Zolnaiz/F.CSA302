#!/usr/bin/env bash
# Лаб №2 — хамгаалалтын үзүүлэн.
#   Windows: энэ хавтсан дахь hamgaalalt.bat дээр хоёр дарна.
#   Ubuntu:  bash hamgaalalt.sh
# Код бүрийн зорилго: report/lab2_hamgaalalt.pdf → "Энэ хавтсанд юу байна?"
# Ногоон мөр гарахад Enter дарвал тушаал ажиллана. Шар мөр — багшид хэлэх санаа.
# Юу хэлэхийг дэлгэрэнгүй: report/lab2_hamgaalalt.pdf
set -u
cd "$(dirname "$0")"
trap 'rm -f FileCopy 2>/dev/null' EXIT   # дуусахад хөрвүүлсэн программыг цэвэрлэнэ

say()  { printf '\n\033[1;33m# %s\033[0m\n' "$*"; }
step() {
  printf '\n\033[1;32m$ %s\033[0m' "$*"
  read -r _ || true
  bash -c "$*"
}

printf '\n\033[1;36m==================== Лаб №2 ====================\033[0m\n'

gcc -Wall -Wextra -o FileCopy FileCopy.c
say "Программ файлын нэрийг асуугаад хуулна, хуулсан файл эхтэйгээ ижил байна"
step "printf 'input.txt\n/tmp/out.txt\n' | ./FileCopy && cmp input.txt /tmp/out.txt && echo 'агуулга ижил'"
say "12 тохиолдлыг шалгасан: том файл, хоосон файл, байхгүй файл, хавтас, ижил файл…"
step "bash test.sh"
say "Программ системээс юу гуйж байгааг харна: openat = нээх, read = унших, write = бичих, close = хаах"
step "rm -f /tmp/out.txt; printf 'input.txt\n/tmp/out.txt\n' | strace -e trace=openat,read,write,close ./FileCopy 2>&1 | tail -12"
say "read 0 буцаавал файл дууссан. Windows хувилбарыг PowerShell-д: gdb -q -batch -x trace_win.gdb FileCopy.exe"

printf '\n\033[1;36m==================== Дууслаа ====================\033[0m\n'
