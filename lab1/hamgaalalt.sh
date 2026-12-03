#!/usr/bin/env bash
# Лаб №1 — хамгаалалтын үзүүлэн.
#   Windows: энэ хавтсан дахь hamgaalalt.bat дээр хоёр дарна.
#   Ubuntu:  bash hamgaalalt.sh
# Код бүрийн зорилго: report/lab1_hamgaalalt.pdf → "Энэ хавтсанд юу байна?"
# Ногоон мөр гарахад Enter дарвал тушаал ажиллана. Шар мөр — багшид хэлэх санаа.
# Юу хэлэхийг дэлгэрэнгүй: report/lab1_hamgaalalt.pdf
set -u
cd "$(dirname "$0")"

say()  { printf '\n\033[1;33m# %s\033[0m\n' "$*"; }
step() {
  printf '\n\033[1;32m$ %s\033[0m' "$*"
  read -r _ || true
  bash -c "$*"
}

printf '\n\033[1;36m==================== Лаб №1 ====================\033[0m\n'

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

printf '\n\033[1;36m==================== Дууслаа ====================\033[0m\n'
