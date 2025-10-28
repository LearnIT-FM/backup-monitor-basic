#!/bin/bash
#monitor.sh (poziom podstawowy)
CPU=$(top -bn1 | awk '/Cpu\(s\)/{print 100-$8}')
MEM=$(free | awk '/Mem/{print $3/$2*100}')
DISK=$(df / | awk 'NR==2{print $5}' | tr -d '%')

if (( ${CPU%.*} > 80 )); then echo "Wysokie użycie CPU: $CPU%" >> ~/alert.txt; fi
if (( ${MEM%.*} > 80 )); then echo "Wysokie użycie RAM: $MEM%" >> ~/alert.txt; fi
if (( DISK > 90 )); then echo "Mało miejsca na dysku: ${DISK}% zajęte" >> ~/alert.txt; fi
