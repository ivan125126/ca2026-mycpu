# T1 test evidence

[Command output and benchmark CSV](appendix.md) · [Original files](originals.tar.gz)

These local runs preceded the implementation commit ffe4baa. The archive preserves all 39 source files byte for byte, including the original appendix. The browsable copies trim trailing spaces and tabs.

| Run | Evidence | Result |
| --- | --- | --- |
| [Initial and intermediate checks](initial/) | [Test log](initial/test.log) | 52 passed, 8 failed |
| [After Exercise 1.7](final/) | [Test log](final/test.log) | 60 passed, 0 failed |
| [Program output](final/test-programs.log) | [rv32emu](final/check-rv32emu.log) | 12/16 and 15/16 respectively. Quiz failures remain in this run. |
| [Benchmark](final/bench.log) | [t1.csv](final/t1.csv) | Ten measured regions |

Run commands from 1-single-cycle/. For the five negative controls, run make test-riscv-tests MUTANT=NAME for each of sra, unsigned-cmp, lui-bit31, load-unsigned and store-word. Each corresponding NAME.log records an expected failure. The unmodified run is in test-riscv-tests.log.
