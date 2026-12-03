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

lab1() {
  cd lab1
  say "WSL2 дээрх Ubuntu: жинхэнэ Linux кернел"
  step "uname -a; grep PRETTY /etc/os-release"
  say "NAT сүлжээ: VM дотоод 172.x хаягтай, интернэт ажиллана"
  step "ip -4 addr show eth0 | grep inet; ping -c 2 8.8.8.8"
  say "Windows-ийн диск /mnt/c дор — файл шууд хуулна"
  step "cp test.txt /tmp/ && cat /tmp/test.txt"
  say "SSH сервер ажиллаж байна (PuTTY-ээр түлхүүрээр нэвтэрнэ)"
  step "service ssh status | head -3"
  say "C → машины код (ELF), Java → bytecode (JVM)"
  step "gcc hello.c -o /tmp/hello && /tmp/hello && file /tmp/hello"
  step "java HelloWorld.java"
  cd ..
}

lab2() {
  cd lab2 && gcc -Wall -Wextra -o FileCopy FileCopy.c
  say "Файл хуулах: нэрийг асууна, бүх алдааг шалгана"
  step "printf 'input.txt\n/tmp/out.txt\n' | ./FileCopy && cmp input.txt /tmp/out.txt && echo 'агуулга ижил'"
  say "12 автомат тест: энгийн, 5 MB, хоосон, байхгүй файл, хавтас, ижил файл, дарж бичих…"
  step "bash test.sh"
  say "strace: openat → fd 3, 4; read/write давтана; read 0 = EOF; close"
  step "rm -f /tmp/out.txt; printf 'input.txt\n/tmp/out.txt\n' | strace -e trace=openat,read,write,close ./FileCopy 2>&1 | tail -12"
  say "Windows хувилбарыг PowerShell-д: gdb -q -batch -x trace_win.gdb FileCopy.exe"
  cd ..
}

lab3() {
  cd lab3 && make -s
  say "3.21: fork() — хүү процесс Collatz дарааллыг хэвлэнэ, эцэг wait() хийнэ"
  step "./collatz 35"
  say "3.22: хүү дундын санах ойд бичнэ, эцэг уншиж хэвлэнэ"
  step "./collatz_shm 35"
  say "3.19: exec-ээс өмнөх хугацааг pipe-аар эцэгт өгч, зөрүүг бодно"
  step "./time_pipe sleep 1; ./time_shm ls > /dev/null"
  say "3.20: 300–5000 PID-ийг bitmap-аар удирдана"
  step "./pid_manager"
  say "3.18: эцэг wait() хийхгүй тул хүү zombie (Z, <defunct>) болно"
  step "timeout 4 ./zombie"
  cd ..
}

lab4() {
  cd lab4 && make -s
  say "4.22: дундаж, min, max-ийг 3 урсгал зэрэг бодно"
  step "./stats 90 81 78 95 79 72 85"
  say "4.23: анхны тоог тусдаа урсгал хэвлэнэ"
  step "./primes 50"
  say "4.24/4.25: Monte Carlo π — Pthreads ба OpenMP (reduction)"
  step "./monte_carlo 10000000; ./monte_carlo_omp 10000000"
  say "4.27: Фибоначчи — урсгал массивт бичнэ, эцэг join хийгээд хэвлэнэ"
  step "./fib 15"
  say "4.28: 100 урсгал PID авна — мутексээр хамгаалсан тул давхардалгүй"
  step "./pid_manager_mt | tail -3"
  say "4.26: мулти-урсгалт date server — холболт бүрт урсгал"
  step "(java DateServerMT.java & s=\$!; sleep 3; java DateClient.java; kill \$s)"
  cd ..
}

lab5() {
  cd lab5
  say "Лаб 5 зөвхөн PDF. Гараар бодсон хариултыг симуляцаар шалгасан"
  step "python3 sched_sim.py"
  say "5.3 FCFS 10.53 / SJF 9.53 / idle+SJF 6.87; 5.4 SJF WT 4.6; 5.5 TAT 30, WT 12.5, CPU 87.5%"
  cd ..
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

[ $# -eq 0 ] && { echo "Хэрэглээ: bash hamgaalalt.sh <лаб №> [...]   (1–12)"; exit 1; }
for n in "$@"; do
  if declare -F "lab$n" > /dev/null; then
    printf '\n\033[1;36m==================== Лаб %s ====================\033[0m\n' "$n"
    "lab$n"
  else
    echo "Лаб $n-д үзүүлэн алга (1–12)"
  fi
done
