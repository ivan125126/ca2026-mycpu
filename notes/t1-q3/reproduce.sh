#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p build
out=$(mktemp -d "$PWD/build/q3-check.XXXXXX")
echo "Results in $out"
make -C 1-single-cycle verilator
for n in 1600 300; do
  make -C software dhrystone LOOPS="$n" BUILD="$out/loops$n"
  args=()
  if [[ $n == 300 ]]; then
    args=("SIM_ARGS=+retire-log=$out/retire.log")
  fi
  make -C 1-single-cycle sim ELF="$out/loops$n/sw/mycpu/rv32i/dhrystone.elf" "${args[@]}" 2>&1 | tee "$out/$n.txt"
  diff -u <(sed -n "/^Dhrystone(/,/^cycles=/p" "notes/t1-q3/$n.txt") <(sed -n "/^Dhrystone(/,/^cycles=/p" "$out/$n.txt")
done
cmp notes/t1-q3/retire.log "$out/retire.log"
grep -nE "mem=r:100010(08|10):" "$out/retire.log"
for span in 11054,11092 157837,157874; do
  sed -n "${span}p" "$out/retire.log" | grep -c "^pc="
done
grep -E "^80000(88.|95c|960|964):" "$out/loops300/sw/mycpu/rv32i/dhrystone.dis"
