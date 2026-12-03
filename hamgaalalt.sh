#!/usr/bin/env bash
# Хамгаалалтын үзүүлэн — лаб бүрийн labN/hamgaalalt.sh-ийг дуудна.
#   bash hamgaalalt.sh 6        # лаб 6
#   bash hamgaalalt.sh 6 7 8    # хэд хэдэн лаб дараалан
# Лаб тус бүрийг дангаар нь: labN хавтсанд hamgaalalt.bat дээр хоёр дарах, эсвэл `bash labN/hamgaalalt.sh`.
set -u
cd "$(dirname "$0")"

[ $# -eq 0 ] && { echo "Хэрэглээ: bash hamgaalalt.sh <лаб №> [...]   (1–12)"; exit 1; }
for n in "$@"; do
  if [ -f "lab$n/hamgaalalt.sh" ]; then
    bash "lab$n/hamgaalalt.sh"
  else
    echo "Лаб $n-д үзүүлэн алга (1–12)"
  fi
done
