# T1 Q3 · Counting loops

Run `bash notes/t1-q3/reproduce.sh` from the repository root with the course toolchain. The script uses the default T1 hardware, builds separate ELFs, compares both program outputs and checks the entire 300-loop trace byte for byte. The command lines carry run-specific stamps, so the output comparison starts at the Dhrystone banner.

[Prediction at 01d740b](../t1-q3.md) · [1600 passes](1600.txt) · [300 passes](300.txt) · [Full retirement log](retire.log)

| LOOPS | perf cycles | perf instret | Exact cycles/loop | Printed | Full cycles = instret |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1600 | 782483 | 782482 | 489.051875 | 489 | 815119 |
| 300 | 146783 | 146782 | 489.276667 (rounded) | 489 | 178715 |

Both runs passed and reported 1163 for DMIPS/MHz × 1000. Using only the two measured regions, the slope is (782483 − 146783) / (1600 − 300) = 489 cycles per iteration. The intercept is 146783 − 300 × 489 = 83 cycles. This confirms the predicted departure from proportional scaling. The shorter run has a higher average because it spreads 83 cycles over fewer iterations. Integer division drops the fractional part in both reports.

## Why the gap is one

The 300-pass trace records the low-word loads at PC 0x80000044. The surrounding high-word reads are zero. Line numbers include the benchmark markers.

| Boundary | CYCLE_LO at 0x10001008 | INSTRET_LO at 0x10001010 | Strictly intervening records |
| --- | --- | --- | ---: |
| Start | 11053, 0x2b2b | 11093, 0x2b53 | 39 |
| End | 157836, 0x2688a | 157875, 0x268b1 | 38 |

Both intervals have 16 records through the return from read_cycle and 19 from entry to read_instret up to the low-word read (excluded). The remaining instructions are in the caller.

| Start lines 11070–11073 | End lines 157853–157855 |
| --- | --- |
| 0x80000880 mv s11,a0 | 0x8000095c mv s0,a0 |
| 0x80000884 sw a1,4(sp) | 0x80000960 mv s2,a1 |
| 0x80000888 lui s5,0x80003 | — |
| 0x8000088c jal read_instret | 0x80000964 jal read_instret |

The extra LUI prepares the upper bits of an address before the loop. It falls inside the cycle window but precedes the first instret sample. Both builds use this sequence once. Subtracting the low words gives 146783 cycles and 146782 instructions. The predicted constant gap follows from the sampling offsets, (40 − 39) = 1, while full-run CPI remains 1.
