#!/usr/bin/env bash
# Хамгаалалтын үзүүлэн — лабын тушаалуудыг нэг нэгээр нь ажиллуулна (Enter дарахад дараагийнх).
#   bash hamgaalalt.sh 6        # лаб 6
#   bash hamgaalalt.sh 6 7 8    # хэд хэдэн лаб дараалан
# Ногоон мөр — ажиллах тушаал (Enter дарна). Шар мөр — багшид хэлэх санаа.
# Дэлгэрэнгүй: labN/report/labN_hamgaalalt.pdf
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
  say "Энэ бол Windows дотор ажиллаж буй жинхэнэ Linux (WSL2)"
  step "uname -a; grep PRETTY /etc/os-release"
  say "Ubuntu өөрийн 172.x хаягтай, интернэт рүү Windows-оор дамжиж гарна (NAT)"
  step "ip -4 addr show eth0 | grep inet; ping -c 2 8.8.8.8"
  say "Windows-ийн C диск энд /mnt/c гэж харагдана — файлыг шууд хуулна"
  step "cp test.txt /tmp/ && cat /tmp/test.txt"
  say "SSH ажиллаж байна — дараа нь PuTTY-ээр түлхүүрээр нэвтэрч үзүүл"
  step "service ssh status | head -3"
  say "C код машины хэл болно (систем бүрт тусад нь хөрвүүлнэ), Java JVM дээр ажиллана"
  step "gcc hello.c -o /tmp/hello && /tmp/hello && file /tmp/hello"
  step "java HelloWorld.java"
  cd ..
}

lab2() {
  cd lab2 && gcc -Wall -Wextra -o FileCopy FileCopy.c
  say "Программ файлын нэрийг асуугаад хуулна, хуулсан файл эхтэйгээ ижил байна"
  step "printf 'input.txt\n/tmp/out.txt\n' | ./FileCopy && cmp input.txt /tmp/out.txt && echo 'агуулга ижил'"
  say "12 тохиолдлыг шалгасан: том файл, хоосон файл, байхгүй файл, хавтас, ижил файл…"
  step "bash test.sh"
  say "Программ системээс юу гуйж байгааг харна: openat = нээх, read = унших, write = бичих, close = хаах"
  step "rm -f /tmp/out.txt; printf 'input.txt\n/tmp/out.txt\n' | strace -e trace=openat,read,write,close ./FileCopy 2>&1 | tail -12"
  say "read 0 буцаавал файл дууссан. Windows хувилбарыг PowerShell-д: gdb -q -batch -x trace_win.gdb FileCopy.exe"
  cd ..
}

lab3() {
  cd lab3 && make -s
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
  cd ..
}

lab4() {
  cd lab4 && make -s
  say "Гурван урсгал зэрэг: нэг нь дундаж, нэг нь хамгийн бага, нэг нь хамгийн их"
  step "./stats 90 81 78 95 79 72 85"
  say "Анхны тоог тусдаа урсгал олж хэвлэнэ"
  step "./primes 50"
  say "Санамсаргүй цэг шидэж π-г олно — Pthreads ба OpenMP (бүх цөмийг ашиглана)"
  step "./monte_carlo 10000000; ./monte_carlo_omp 10000000"
  say "Урсгал Фибоначчийг массивт бичнэ, үндсэн программ хүлээгээд хэвлэнэ"
  step "./fib 15"
  say "100 урсгал зэрэг дугаар авсан ч давхардал 0 — мутексээр түгжсэн"
  step "./pid_manager_mt | tail -3"
  say "Сервер клиент бүрт тусдаа урсгал гаргадаг тул олуулаа зэрэг холбогдоно"
  step "(java DateServerMT.java & s=\$!; sleep 3; java DateClient.java; kill \$s)"
  cd ..
}

lab5() {
  cd lab5
  say "Лаб 5 зөвхөн тайлан. Гараар бодсон хариултаа программаар шалгасан"
  step "python3 sched_sim.py"
  say "Тоонууд тайлантай таарч байна. Хамгийн бага хүлээлт SJF — 4.6. Одоо PDF-ээс 5.4-ийг үзүүл"
  cd ..
}

lab6() {
  cd lab6 && make -s
  say "Номын анхны код — 5 лиценз, 8 урсгал, ямар ч түгжээгүй"
  step "./race"
  say "Peak held 5-аас их — 5 лиценз байхад түүнээс олон олгогдсон, алдаа! 'Үлдсэн үү?' гэж шалгах, 'хас' хоёрын хооронд өөр урсгал орж ирдэг (тоо нь ажиллуулах бүрт өөр)"
  step "./mutex"
  say "Шалгах, хасах хоёрыг мутексээр түгжсэн — одоо зөв. Гэхдээ хүрэхгүй бол шууд татгалздаг"
  step "./monitor"
  say "Монитор: хүрэхгүй бол татгалзахгүй, хүлээлгэнэ. Буцааж өгөхөд сэрээнэ → татгалзал 0"
  step "make test"
  say "Гурвыг гурав дахин: race үргэлж алдаатай, mutex ба monitor үргэлж зөв"
  cd ..
}

lab7() {
  cd lab7 && make -s
  say "Нэг эгнээтэй гүүр — тариаланч бүр урсгал. Эсрэг талынх гүүрэн дээр байвал хүлээнэ"
  step "./bridge 4 4 fair"
  say "Гүүрэн дээр үргэлж нэг чиглэлийнхэн. Нэг талаас 2-оос илүү дараалж орохгүй тул хэн ч үүрд хүлээхгүй. Зөрчил 0"
  step "java Transaction naive"
  say "Гацлаа! Нэг нь A-г барьчихаад B-г, нөгөө нь B-г барьчихаад A-г хүлээж байна — тойрог хүлээлт"
  step "java Transaction ordered"
  say "Засвар: түгжээг үргэлж ижил дарааллаар авна → тойрог үүсэхгүй. Нийт мөнгө 2000 хэвээр"
  step "python3 banker.py"
  say "Банкирын алгоритм: бүх урсгал дуусах дараалал байвал аюулгүй"
  cd ..
}

lab8() {
  cd lab8 && make -s
  say "Хаягийг хуудас + оффсет болгоно (хуудас 4096 байт)"
  step "./addresses 19986"
  say "Номын жишээ: 4 × 4096 + 3602 = 19986 — таарч байна"
  step "./addresses 4095; ./addresses 4096"
  say "4095 — 0-р хуудасны сүүлийн байт, нэг нэмэхэд 1-р хуудасны эхний байт"
  step "./addresses 4294967295; ./addresses 4294967296; ./addresses abc"
  say "32 битэд багтахгүй, эсвэл тоо биш бол алдаа гаргана"
  step "python3 memcalc.py"
  say "Тайлангийн 9.6, 9.7-ийн тооцоог шалгасан"
  cd ..
}

lab9() {
  cd lab9 && make -s
  say "Номын жишээ дараалал, 3 фрэйм — FIFO, LRU, OPT хэдэн page fault гаргах вэ"
  step "./page_replace 3 -r '7 0 1 2 0 3 0 4 2 3 0 3 2 1 2 0 1 7 0 1'"
  say "FIFO 15, LRU 12, OPT 9 — номын хариутай яг таарч байна"
  step "./page_replace 3"
  say "Санамсаргүй дараалал: OPT үргэлж хамгийн цөөн, LRU ихэнхдээ FIFO-оос сайн"
  step "./page_replace 3 -r '1 2 3 4 1 2 5 1 2 3 4 5' | grep FIFO; ./page_replace 4 -r '1 2 3 4 1 2 5 1 2 3 4 5' | grep FIFO"
  say "Belady: FIFO-д фрэйм нэмэхэд fault 9 → 10 болж ӨССӨН"
  step "python3 vmcalc.py"
  say "Тайлангийн 10.4–10.9-ийн тооцоог шалгасан"
  cd ..
}

lab10() {
  cd lab10 && make -s
  say "Номын жишээ: толгой 53 дээр, 8 хүсэлт"
  step "./disk_sched 53 -c 200 -r '98 183 37 122 14 124 65 67'"
  say "FCFS 640, SCAN 236 — номтой таарч байна"
  step "python3 diskcalc.py | head -4"
  say "Толгой хаашаа явсныг алхам алхмаар. SCAN цахилгаан шат шиг нэг зах хүртэл явж буцна"
  step "./disk_sched 2150"
  say "1000 хүсэлт: FCFS ~1.6 сая, SCAN ~7 мянга — 200 гаруй дахин бага"
  step "./disk_sched 5000"
  say "Цилиндр 0–4999 тул 5000 буруу — алдаа"
  cd ..
}

lab11() { say "Лаб 11 программгүй — lab11/report/lab11_report.pdf-ийг нээгээд 12.4, 12.5-ыг тайлбарла"; }
lab12() { say "Лаб 12 программгүй — lab12/report/lab12_report.pdf-ийг нээгээд 13.7, 13.5-ыг тайлбарла"; }

[ $# -eq 0 ] && { echo "Хэрэглээ: bash hamgaalalt.sh <лаб №> [...]   (1–12)"; exit 1; }
for n in "$@"; do
  if declare -F "lab$n" > /dev/null; then
    printf '\n\033[1;36m==================== Лаб %s ====================\033[0m\n' "$n"
    "lab$n"
  else
    echo "Лаб $n-д үзүүлэн алга (1–12)"
  fi
done
