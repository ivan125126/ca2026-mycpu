#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p build
out=$(mktemp -d "$PWD/build/q2-check.XXXXXX")
echo "Results in $out"
make -C 1-single-cycle verilator RAM_BYTES=65536
make -C software quicksort BUILD="$out/original"
make -C software quicksort BUILD="$out/fixed" \
  LDFLAGS="-march=rv32i -mabi=ilp32 -nostdlib -static -T $PWD/notes/t1-q2/link.ld -Wl,--no-warn-rwx-segments"

for variant in original fixed; do
  prefix="$out/$variant"
  status=0
  make -C 1-single-cycle sim RAM_BYTES=65536 \
    ELF="$prefix/sw/mycpu/rv32i/quicksort.elf" \
    SIM_ARGS="+retire-log=$prefix.log" > "$prefix.txt" 2>&1 || status=$?
  tail -6 "$prefix.txt"
  tail -2 "$prefix.log"
  if [[ $variant == original ]]; then
    test "$status" = 2
    grep -q "Error 69" "$prefix.txt"
  else
    test "$status" = 0
    grep -E "^(n=|sorted=)" "$prefix.txt" | diff -u software/programs/quicksort/expected.txt -
  fi
  cmp "notes/t1-q2/$variant.log" "$prefix.log"
done
echo "Both retirement logs match."
