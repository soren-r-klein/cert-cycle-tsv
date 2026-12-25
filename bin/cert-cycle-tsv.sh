#!/usr/bin/env sh
set -eu
[ $# -eq 1 ] && [ -r "$1" ] || exit 66
cycles=$(cat /sys/class/power_supply/BAT0/cycle_count 2>/dev/null || printf "0")
exp=$(openssl x509 -in "$1" -noout -enddate 2>/dev/null | cut -d= -f2)
[ -n "$exp" ] || exit 65
printf "cert\tcycles\texpires\n%s\t%s\t%s\n" "$1" "$cycles" "$exp"