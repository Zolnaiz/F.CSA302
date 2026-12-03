#!/usr/bin/env bash
# Хамгаалалтын үзүүлэн — лабын тушаалуудыг нэг нэгээр нь ажиллуулна (Enter дарахад дараагийнх).
#   bash hamgaalalt.sh 6        # лаб 6
#   bash hamgaalalt.sh 6 7 8    # хэд хэдэн лаб дараалан
# Тушаал бүрийг эхлээд харуулна → Enter → ажиллуулна. Тайлбар (# ...) нь хэлэх санаа.
set -u
cd "$(dirname "$0")"

say()  { printf '\n\033[1;33m# %s\033[0m\n' "$*"; }
step() {
  printf '\n\033[1;32m$ %s\033[0m' "$*"
  read -r _ || true
  bash -c "$*"
}

lab6() {
  cd lab6 && make -s
  say "6.33: нөөцийн тоолуур (5 лиценз) синхрончлолгүй — уралдааны нөхцөл"
  step "./race"
  say "Peak held > 5, Final available != 5 → алдаа. Шалтгаан: available_resources-ийг шалгах ба өөрчлөх хоёрын хооронд өөр урсгал орж ирдэг"
  step "./mutex"
  say "6.33c: шалгах+өөрчлөхийг мутексээр атомар болгосон → зөв. Хүрэлцэхгүй бол -1 буцаадаг тул татгалзал олон"
  step "./monitor"
  say "6.34: монитор — хүрэлцэхгүй бол pthread_cond_wait-ээр хүлээнэ → 0 татгалзал"
  step "make test"
  cd ..
}

lab7() {
  cd lab7 && make -s
  say "8.32: нэг эгнээтэй гүүр — тариаланч бүр урсгал, мутекс + condition variable"
  step "./bridge 4 4 fair"
  say "Гүүрэн дээр нэг чиглэлийнхэн л байна. Fair: нөгөө тал хүлээж байвал нэг чиглэлээс 2-оос илүү дараалж орохгүй → хомсдолгүй. Төгсгөлд зөрчил 0"
  step "java Transaction naive"
  say "Figure 8.7: A→B, B→A хоёр урсгал бие биенийхээ түгжээг хүлээж гацав — circular wait"
  step "java Transaction ordered"
  say "8.33: identityHashCode-оор эрэмбэлж бага хэштэйг үргэлж эхэлж авна → тойрог хүлээлт боломжгүй"
  step "python3 banker.py"
  say "8.3 ба 8.9: банкирын алгоритм — Need = Max − Allocation, аюулгүй дараалал хайна"
  cd ..
}

lab8() {
  cd lab8 && make -s
  say "9.28: 32 бит хаяг, 4 KB хуудас → хуудас = хаяг >> 12, оффсет = хаяг & 0xFFF"
  step "./addresses 19986"
  say "Шалгах: 4 × 4096 + 3602 = 19986"
  step "./addresses 4095; ./addresses 4096"
  say "4095 — 0-р хуудасны сүүлийн байт, 4096 — 1-р хуудасны эхний байт"
  step "./addresses 4294967295; ./addresses 4294967296; ./addresses abc"
  say "Хамгийн том 32 бит хаяг; түүнээс их эсвэл тоо биш бол алдаа"
  step "python3 memcalc.py"
  say "9.6 first/best/worst-fit, 9.7 хуудас/оффсет"
  cd ..
}

lab9() {
  cd lab9 && make -s
  say "10.44: FIFO, LRU, OPT — ижил лавлагааны мөр дээр page fault тоолно"
  step "./page_replace 3 -r '7 0 1 2 0 3 0 4 2 3 0 3 2 1 2 0 1 7 0 1'"
  say "Номын жишээ: FIFO 15, LRU 12, OPT 9 — номтой таарч байна"
  step "./page_replace 3"
  say "Санамсаргүй мөр (0–9): OPT ≤ LRU, ихэнхдээ LRU ≤ FIFO"
  step "./page_replace 3 -r '1 2 3 4 1 2 5 1 2 3 4 5' | grep FIFO; ./page_replace 4 -r '1 2 3 4 1 2 5 1 2 3 4 5' | grep FIFO"
  say "Belady-ийн аномали: FIFO-д фрэйм 3 → 4 болоход fault 9 → 10 болж өсөв"
  step "python3 vmcalc.py"
  cd ..
}

lab10() {
  cd lab10 && make -s
  say "11.27: 5000 цилиндр, 1000 санамсаргүй хүсэлт, FCFS / SCAN / C-SCAN"
  step "./disk_sched 53 -c 200 -r '98 183 37 122 14 124 65 67'"
  say "Номын жишээ: FCFS 640, SCAN 236"
  step "python3 diskcalc.py | head -4"
  say "Толгойн явсан зам алхам алхмаар"
  step "./disk_sched 2150"
  say "FCFS ~1.6 сая, SCAN ~7 мянга, C-SCAN ~10 мянга цилиндр — 200 дахин бага"
  step "./disk_sched 5000"
  say "Буруу байрлал → алдаа"
  cd ..
}

lab11() { say "Лаб 11 (Бүлэг 12): программгүй — lab11/report/lab11_report.pdf-ийг нээж хариултаа тайлбарла"; }
lab12() { say "Лаб 12 (Бүлэг 13): программгүй — lab12/report/lab12_report.pdf-ийг нээж хариултаа тайлбарла"; }

[ $# -eq 0 ] && { echo "Хэрэглээ: bash hamgaalalt.sh <лаб №> [...]   (6–12)"; exit 1; }
for n in "$@"; do
  if declare -F "lab$n" > /dev/null; then
    printf '\n\033[1;36m==================== Лаб %s ====================\033[0m\n' "$n"
    "lab$n"
  else
    echo "Лаб $n-д үзүүлэн алга (6–12)"
  fi
done
