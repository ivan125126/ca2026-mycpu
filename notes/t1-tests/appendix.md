## Appendix A · T1 command output

The working directory for these commands was 1-single-cycle/. Each negative test ran separately. The nonzero exits in the mutant logs are expected. The Quiz failures in the program checks remain open.

### make test-riscv-tests

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
cd /home/user/ca2026-mycpu && MUTANT= sbt -batch -Dmycpu.build=/home/user/ca2026-mycpu/build "singleCycle/testOnly mycpu.singlecycle.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/user/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/user/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T1 core
[info] - should pass every rv32ui test of the bootcamp
[info]   + rv32ui: 40 of 40 passed
[info] Run completed in 20 seconds, 838 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 22 s, completed Dec 21, 2026, 2:41:00 PM
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make test-programs

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
  TOPGEN   singleCycle/runMain mycpu.singlecycle.Emit /home/user/ca2026-mycpu/build/t1/gen uartDivider=16
  VERILATE /home/user/ca2026-mycpu/build/t1/Vsim
  CXXWARN  main.cpp elf.cpp obs.cpp uart.cpp vga.cpp phone.cpp
PASS add (exit 0, 1 lines, cycles=570 instret=570)
PASS lw (exit 0, 1 lines, cycles=355 instret=355)
PASS beq (exit 0, 1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, 6 lines, cycles=2554443 instret=2554443)
PASS quicksort (exit 0, 2 lines, cycles=31237 instret=31237)
PASS sb (exit 0, 11 lines, cycles=22097 instret=22097)
PASS strings (exit 0, 9 lines, cycles=33624 instret=33624)
PASS muldiv (exit 0, 31 lines, cycles=578296 instret=578296)
PASS jit (exit 42, 1 lines, cycles=932 instret=932)
PASS qrcode (exit 0, 132 lines, cycles=5569372 instret=5569372)
PASS dhrystone (exit 0, 17 lines, cycles=276699 instret=276699)
PASS duremark (exit 0, 7 lines, cycles=1940413 instret=1940413)
FAIL quiz-arith: console output differs from programs/quiz-arith/expected.txt
--- /tmp/tmp.Sybtdh4QGW/want	2026-12-21 14:40:25.213189356 +0800
+++ /tmp/tmp.Sybtdh4QGW/got	2026-12-21 14:40:25.211234867 +0800
@@ -1,7 +1,7 @@
-quiz: mulu ok
-quiz: qmul15 ok
-quiz: udivmod ok
-quiz: isqrt ok
-quiz: smin ok
-quiz: clz5 ok
-quiz: quiz-arith complete
+quiz: mulu FAILED 4677 of 9698 checks, first: mulu(700, 91) = 0, not 63700
+quiz: qmul15 FAILED 4958 of 10096 checks, first: qmul15(24576, 8192) = 0, not 6144
+quiz: udivmod FAILED 4134 of 8352 checks, first: udivmod(50000, 7) = 0 r 0, not 7142 r 6
+quiz: isqrt FAILED 1629 of 3370 checks, first: isqrt(1) = 0 r 0
+quiz: smin FAILED 3402 of 6882 checks, first: smin(0, -1) = 0
+quiz: clz5 FAILED 1572 of 3258 checks, first: clz5(0xa40) = 0, not 20
+quiz: quiz-arith FAILED
FAIL quiz-sine: console output differs from programs/quiz-sine/expected.txt
--- /tmp/tmp.Sybtdh4QGW/want	2026-12-21 14:40:26.252778194 +0800
+++ /tmp/tmp.Sybtdh4QGW/got	2026-12-21 14:40:26.251535728 +0800
@@ -1,5 +1,5 @@
-quiz: f32_to_bf16 ok
-quiz: fold ok
-quiz: mulq15 ok
-quiz: sinq ok
-quiz: quiz-sine complete
+quiz: f32_to_bf16 FAILED 12582 of 25182 checks, first: f32_to_bf16(0x3eaaaaab) = 0x0, not 0x3eab
+quiz: fold FAILED 14395 of 29030 checks, first: fold(512) = (0, 0), not (512, 0)
+quiz: mulq15 FAILED 4601 of 11666 checks, first: mulq15(19200, 19200) = 0, not 11250
+quiz: sinq FAILED 1030 of 3088 checks, first: sinq(256) = 0, not 12530
+quiz: quiz-sine FAILED
FAIL quiz-nn: console output differs from programs/quiz-nn/expected.txt
--- /tmp/tmp.Sybtdh4QGW/want	2026-12-21 14:40:27.021706908 +0800
+++ /tmp/tmp.Sybtdh4QGW/got	2026-12-21 14:40:27.020800196 +0800
@@ -1,7 +1,7 @@
-quiz: rank ok
-quiz: slot ok
-quiz: state_copy ok
-quiz: mul16 ok
-quiz: net ok
-quiz: dfs ok
-quiz: quiz-nn complete
+quiz: rank FAILED 6724 of 13456 checks, first: rank(1234, 417) = 0, not 1477515
+quiz: slot FAILED 2111 of 4222 checks, first: slot(0) = 0x0, not 0x80007260
+quiz: state_copy FAILED 112 of 256 checks, first: state_copy(0, 2): byte 0 of the array is 0xc01f3ab0, not 0x8632a542
+quiz: mul16 FAILED 5182 of 10598 checks, first: mul16(1, 1) = 0, not 1
+quiz: net FAILED 373 of 749 checks, first: net(0) = 0, not 15
+quiz: dfs FAILED 317 of 624 checks, first: dfs(0, 0xffffffff) = 0x0, not 0xffffffff
+quiz: quiz-nn FAILED
FAIL quiz-enc: console output differs from programs/quiz-enc/expected.txt
--- /tmp/tmp.Sybtdh4QGW/want	2026-12-21 14:40:27.846884846 +0800
+++ /tmp/tmp.Sybtdh4QGW/got	2026-12-21 14:40:27.845436636 +0800
@@ -1,11 +1,11 @@
-quiz: mk_i ok
-quiz: mk_s ok
-quiz: mk_b ok
-quiz: mk_j ok
-quiz: mk_u ok
-quiz: run_i ok
-quiz: run_s ok
-quiz: run_b ok
-quiz: run_j ok
-quiz: run_u ok
-quiz: quiz-enc complete
+quiz: mk_i FAILED 4974 of 9948 checks, first: mk_i(op=0x13, f3=0, rd=1, rs1=3, imm=-2048) = 0x00000000, not 0x80018093
+quiz: mk_s FAILED 4217 of 8434 checks, first: mk_s(f3=0, rs1=2, rs2=7, imm=-2048) = 0x00000000, not 0x80710023
+quiz: mk_b FAILED 4221 of 8442 checks, first: mk_b(f3=0, rs1=2, rs2=7, off=-4096) = 0x00000000, not 0x80710063
+quiz: mk_j FAILED 1537 of 3074 checks, first: mk_j(rd=6, off=2) = 0x00000000, not 0x0020036f
+quiz: mk_u FAILED 1272 of 2544 checks, first: mk_u(op=0x37, rd=1, imm20=0x1) = 0x00000000, not 0x000010b7
+quiz: run_i FAILED 1616 of 1616 checks, first: op-imm f3=0 imm=0: the word 0x00000000 of mk_i is not 0x00050513, so it was not run
make: *** [../sim/task.mk:261: test-programs] Error 1
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make check-rv32emu

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
PASS add (exit 0, a0 0, 1 lines, cycles=570 instret=570)
PASS lw (exit 0, a0 0, 1 lines, cycles=355 instret=355)
PASS beq (exit 0, a0 0, 1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2554443 instret=2554443)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=31237 instret=31237)
PASS sb (exit 0, a0 0, 11 lines, cycles=22097 instret=22097)
PASS strings (exit 0, a0 0, 9 lines, cycles=33624 instret=33624)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=578296 instret=578296)
PASS jit (exit 42, a0 42, 1 lines, cycles=932 instret=932)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=5569372 instret=5569372)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=276699 instret=276699)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1940413 instret=1940413)
PASS quiz-arith (exit 6, a0 6, 7 lines, cycles=4571267 instret=4571267)
PASS quiz-sine (exit 4, a0 4, 5 lines, cycles=5889583 instret=5889583)
FAIL quiz-nn: console output differs from rv32emu
--- /tmp/tmp.CK1sRJpAAL/want	2026-12-21 14:40:33.985528680 +0800
+++ /tmp/tmp.CK1sRJpAAL/got	2026-12-21 14:40:33.976478501 +0800
@@ -1,5 +1,5 @@
 quiz: rank FAILED 6724 of 13456 checks, first: rank(1234, 417) = 0, not 1477515
-quiz: slot FAILED 2111 of 4222 checks, first: slot(0) = 0x0, not 0x80006f10
+quiz: slot FAILED 2111 of 4222 checks, first: slot(0) = 0x0, not 0x80007260
 quiz: state_copy FAILED 112 of 256 checks, first: state_copy(0, 2): byte 0 of the array is 0xc01f3ab0, not 0x8632a542
 quiz: mul16 FAILED 5182 of 10598 checks, first: mul16(1, 1) = 0, not 1
 quiz: net FAILED 373 of 749 checks, first: net(0) = 0, not 15
PASS quiz-enc (exit 10, a0 10, 11 lines, cycles=4642162 instret=4642162)
make: *** [../sim/task.mk:265: check-rv32emu] Error 1
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make check-uart

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16734 instret=16734
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11791 instret=11791
check-model (uart): PASS
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make cosim-programs

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
  RUN      fibonacci (+retire-log)
  RUN      quicksort (+retire-log)
  RUN      sb (+retire-log)
  RUN      strings (+retire-log)
  RUN      jit (+retire-log)
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS fibonacci: 2554443 records in 2554443 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quicksort: 31237 records in 31237 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS sb: 22097 records in 22097 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS strings: 33624 records in 33624 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS jit: 932 records in 932 cycles (0 without a record) agree with the golden model, exit 42
[info] PASS quiz-arith: 4571267 records in 4571267 cycles (0 without a record) agree with the golden model, exit 6
[info] PASS quiz-sine: 5889583 records in 5889583 cycles (0 without a record) agree with the golden model, exit 4
[info] PASS quiz-nn: 4603135 records in 4603135 cycles (0 without a record) agree with the golden model, exit 6
[info] PASS quiz-enc: 4642162 records in 4642162 cycles (0 without a record) agree with the golden model, exit 10
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make cosim-random

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/user/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/user/ca2026-mycpu/)
[info] CoSimSpec:
[info] The T1 core
[info] - should run the random programs of VER-05: 500 programs, as the golden model does
[info]   + seeds 0 to 499
[info] Run completed in 1 minute, 15 seconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 76 s (0:01:16.0), completed Dec 21, 2026, 2:43:43 PM
  OK      VER-05 T1: 1 test(s) of 500 random programs from seed 0
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make lint

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
  LINT     /home/user/ca2026-mycpu/build/t1/gen/SimTop.sv
  LINT     /home/user/ca2026-mycpu/build/t1/gen/SimTop.sv: no warnings
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make test-riscv-tests MUTANT=sra

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
cd /home/user/ca2026-mycpu && MUTANT=sra sbt -batch -Dmycpu.build=/home/user/ca2026-mycpu/build "singleCycle/testOnly mycpu.singlecycle.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/user/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/user/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T1 core
[info] - should pass every rv32ui test of the bootcamp (mutant sra: must fail) *** FAILED ***
[info]   List("lui: instruction 6 (cycle 7):
[info]     core:  80000018  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000018  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     before it:
[info]       80000008  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000000c  04709a63  bne ra, t2, 0x80000060
[info]       80000010  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000014  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "sra: instruction 9 (cycle 10):
[info]     core:  80000024  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000024  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     before it:
[info]       80000014  58771463  bne a4, t2, 0x8000059c
[info]       80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000001c  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       80000020  00100613  addi a2, zero, 1         a2 <- 0x00000001", "srai: instruction 7 (cycle 8):
[info]     core:  8000001c  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 8000001c  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     before it:
[info]       8000000c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000010  2a771463  bne a4, t2, 0x800002b8
[info]       80000014  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000018  800006b7  lui a3, 0x80000          a3 <- 0x80000000") was not empty
[info]   lui: instruction 6 (cycle 7):
[info]     core:  80000018  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000018  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     before it:
[info]       80000008  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000000c  04709a63  bne ra, t2, 0x80000060
[info]       80000010  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000014  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]   sra: instruction 9 (cycle 10):
[info]     core:  80000024  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000024  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     before it:
[info]       80000014  58771463  bne a4, t2, 0x8000059c
[info]       80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000001c  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       80000020  00100613  addi a2, zero, 1         a2 <- 0x00000001
[info]   srai: instruction 7 (cycle 8):
[info]     core:  8000001c  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 8000001c  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     before it:
[info]       8000000c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000010  2a771463  bne a4, t2, 0x800002b8
[info]       80000014  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000018  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:29)
[info]   + rv32ui: 37 of 40 passed
[info] Run completed in 17 seconds, 419 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.singlecycle.RiscvTestsSpec
[error] (singleCycle / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 19 s, completed Dec 21, 2026, 2:41:23 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make test-riscv-tests MUTANT=unsigned-cmp

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
cd /home/user/ca2026-mycpu && MUTANT=unsigned-cmp sbt -batch -Dmycpu.build=/home/user/ca2026-mycpu/build "singleCycle/testOnly mycpu.singlecycle.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/user/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/user/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T1 core
[info] - should pass every rv32ui test of the bootcamp (mutant unsigned-cmp: must fail) *** FAILED ***
[info]   List("bge: instruction 27 (cycle 28):
[info]     core:  8000008c  0020d663  bge ra, sp, 0x80000098
[info]     model: 8000008c  0020d663  bge ra, sp, 0x80000098   pc <- 0x80000098
[info]     fields that differ:
[info]       nextPc: core 0x80000090, model 0x80000098
[info]     before it:
[info]       80000074  00301663  bne zero, gp, 0x80000080 pc <- 0x80000080
[info]       80000080  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000084  00100093  addi ra, zero, 1         ra <- 0x00000001
[info]       80000088  fff00113  addi sp, zero, -1        sp <- 0xffffffff", "blt: instruction 9 (cycle 10):
[info]     core:  8000002c  0020c663  blt ra, sp, 0x80000038
[info]     model: 8000002c  0020c663  blt ra, sp, 0x80000038   pc <- 0x80000038
[info]     fields that differ:
[info]       nextPc: core 0x80000030, model 0x80000038
[info]     before it:
[info]       80000014  00301663  bne zero, gp, 0x80000020 pc <- 0x80000020
[info]       80000020  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000024  fff00093  addi ra, zero, -1        ra <- 0xffffffff
[info]       80000028  00100113  addi sp, zero, 1         sp <- 0x00000001", "slt: instruction 27 (cycle 28):
[info]     core:  8000006c  00c5a733  slt a4, a1, a2           a4 <- 0x00000001
[info]     model: 8000006c  00c5a733  slt a4, a1, a2           a4 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000001, model 0x00000000
[info]     before it:
[info]       8000005c  46771663  bne a4, t2, 0x800004c8
[info]       80000060  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000064  00000593  addi a1, zero, 0         a1 <- 0x00000000
[info]       80000068  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000", "slti: instruction 22 (cycle 23):
[info]     core:  80000058  8006a713  slti a4, a3, -2048       a4 <- 0x00000001
[info]     model: 80000058  8006a713  slti a4, a3, -2048       a4 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000001, model 0x00000000
[info]     before it:
[info]       80000048  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000004c  22771463  bne a4, t2, 0x80000274
[info]       80000050  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000054  00000693  addi a3, zero, 0         a3 <- 0x00000000") was not empty
[info]   bge: instruction 27 (cycle 28):
[info]     core:  8000008c  0020d663  bge ra, sp, 0x80000098
[info]     model: 8000008c  0020d663  bge ra, sp, 0x80000098   pc <- 0x80000098
[info]     fields that differ:
[info]       nextPc: core 0x80000090, model 0x80000098
[info]     before it:
[info]       80000074  00301663  bne zero, gp, 0x80000080 pc <- 0x80000080
[info]       80000080  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000084  00100093  addi ra, zero, 1         ra <- 0x00000001
[info]       80000088  fff00113  addi sp, zero, -1        sp <- 0xffffffff
[info]   blt: instruction 9 (cycle 10):
[info]     core:  8000002c  0020c663  blt ra, sp, 0x80000038
[info]     model: 8000002c  0020c663  blt ra, sp, 0x80000038   pc <- 0x80000038
[info]     fields that differ:
[info]       nextPc: core 0x80000030, model 0x80000038
[info]     before it:
[info]       80000014  00301663  bne zero, gp, 0x80000020 pc <- 0x80000020
[info]       80000020  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000024  fff00093  addi ra, zero, -1        ra <- 0xffffffff
[info]       80000028  00100113  addi sp, zero, 1         sp <- 0x00000001
[info]   slt: instruction 27 (cycle 28):
[info]     core:  8000006c  00c5a733  slt a4, a1, a2           a4 <- 0x00000001
[info]     model: 8000006c  00c5a733  slt a4, a1, a2           a4 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000001, model 0x00000000
[info]     before it:
[info]       8000005c  46771663  bne a4, t2, 0x800004c8
[info]       80000060  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000064  00000593  addi a1, zero, 0         a1 <- 0x00000000
[info]       80000068  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]   slti: instruction 22 (cycle 23):
[info]     core:  80000058  8006a713  slti a4, a3, -2048       a4 <- 0x00000001
[info]     model: 80000058  8006a713  slti a4, a3, -2048       a4 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000001, model 0x00000000
[info]     before it:
[info]       80000048  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000004c  22771463  bne a4, t2, 0x80000274
[info]       80000050  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000054  00000693  addi a3, zero, 0         a3 <- 0x00000000 (RiscvTestsSpec.scala:29)
[info]   + rv32ui: 36 of 40 passed
[info] Run completed in 14 seconds, 416 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.singlecycle.RiscvTestsSpec
[error] (singleCycle / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 16 s, completed Dec 21, 2026, 2:41:43 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make test-riscv-tests MUTANT=lui-bit31

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
cd /home/user/ca2026-mycpu && MUTANT=lui-bit31 sbt -batch -Dmycpu.build=/home/user/ca2026-mycpu/build "singleCycle/testOnly mycpu.singlecycle.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/user/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/user/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T1 core
[info] - should pass every rv32ui test of the bootcamp (mutant lui-bit31: must fail) *** FAILED ***
[info]   List("add: instruction 20 (cycle 21):
[info]     core:  80000050  ffff8637  lui a2, 0xffff8          a2 <- 0x7fff8000
[info]     model: 80000050  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]     fields that differ:
[info]       rdValue: core 0x7fff8000, model 0xffff8000
[info]     before it:
[info]       80000040  00a00393  addi t2, zero, 10        t2 <- 0x0000000a
[info]       80000044  48771e63  bne a4, t2, 0x800004e0
[info]       80000048  00500193  addi gp, zero, 5         gp <- 0x00000005
[info]       8000004c  00000593  addi a1, zero, 0         a1 <- 0x00000000", "addi: instruction 21 (cycle 22):
[info]     core:  80000054  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000054  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000044  80068713  addi a4, a3, -2048       a4 <- 0xfffff800
[info]       80000048  80000393  addi t2, zero, -2048     t2 <- 0xfffff800
[info]       8000004c  22771e63  bne a4, t2, 0x80000288
[info]       80000050  00600193  addi gp, zero, 6         gp <- 0x00000006", "and: instruction 1 (cycle 2):
[info]     core:  80000004  ff0105b7  lui a1, 0xff010          a1 <- 0x7f010000
[info]     model: 80000004  ff0105b7  lui a1, 0xff010          a1 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002", "andi: instruction 1 (cycle 2):
[info]     core:  80000004  ff0106b7  lui a3, 0xff010          a3 <- 0x7f010000
[info]     model: 80000004  ff0106b7  lui a3, 0xff010          a3 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002", "auipc: instruction 14 (cycle 15):
[info]     core:  80000038  ffffe3b7  lui t2, 0xffffe          t2 <- 0x7fffe000
[info]     model: 80000038  ffffe3b7  lui t2, 0xffffe          t2 <- 0xffffe000
[info]     fields that differ:
[info]       rdValue: core 0x7fffe000, model 0xffffe000
[info]     before it:
[info]       80000028  ffffe517  auipc a0, 0xffffe        a0 <- 0x7fffe028
[info]       8000002c  8fc50513  addi a0, a0, -1796       a0 <- 0x7fffd924
[info]       80000030  004005ef  jal a1, 0x80000034       a1 <- 0x80000034
[info]       80000034  40b50533  sub a0, a0, a1           a0 <- 0xffffd8f0", "bgeu: instruction 55 (cycle 56):
[info]     core:  80000118  800000b7  lui ra, 0x80000          ra <- 0x00000000
[info]     model: 80000118  800000b7  lui ra, 0x80000          ra <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000104  0020f463  bgeu ra, sp, 0x8000010c
[info]       80000108  00301463  bne zero, gp, 0x80000110 pc <- 0x80000110
[info]       80000110  fe20fee3  bgeu ra, sp, 0x8000010c
[info]       80000114  00b00193  addi gp, zero, 11        gp <- 0x0000000b", "bltu: instruction 37 (cycle 38):
[info]     core:  800000b8  800000b7  lui ra, 0x80000          ra <- 0x00000000
[info]     model: 800000b8  800000b7  lui ra, 0x80000          ra <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       800000a4  0020e463  bltu ra, sp, 0x800000ac
[info]       800000a8  00301463  bne zero, gp, 0x800000b0 pc <- 0x800000b0
[info]       800000b0  fe20eee3  bltu ra, sp, 0x800000ac
[info]       800000b4  00800193  addi gp, zero, 8         gp <- 0x00000008", "ld_st: instruction 327 (cycle 328):
[info]     core:  8000051c  aabbd0b7  lui ra, 0xaabbd          ra <- 0x2abbd000
[info]     model: 8000051c  aabbd0b7  lui ra, 0xaabbd          ra <- 0xaabbd000
[info]     fields that differ:
[info]       rdValue: core 0x2abbd000, model 0xaabbd000
[info]     before it:
[info]       8000050c  14771ee3  bne a4, t2, 0x80000e68
[info]       80000510  01400193  addi gp, zero, 20        gp <- 0x00000014
[info]       80000514  00001117  auipc sp, 0x1            sp <- 0x80001514
[info]       80000518  97c10113  addi sp, sp, -1668       sp <- 0x80000e90", "lh: instruction 24 (cycle 25):
[info]     core:  80000060  fffff7b7  lui a5, 0xfffff          a5 <- 0x7ffff000
[info]     model: 80000060  fffff7b7  lui a5, 0xfffff          a5 <- 0xfffff000
[info]     fields that differ:
[info]       rdValue: core 0x7ffff000, model 0xfffff000
[info]     before it:
[info]       80000050  000013b7  lui t2, 0x1              t2 <- 0x00001000
[info]       80000054  ff038393  addi t2, t2, -16         t2 <- 0x00000ff0
[info]       80000058  24771263  bne a4, t2, 0x8000029c
[info]       8000005c  00500193  addi gp, zero, 5         gp <- 0x00000005", "lui: instruction 5 (cycle 6):
[info]     core:  80000014  fffff0b7  lui ra, 0xfffff          ra <- 0x7ffff000
[info]     model: 80000014  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]     fields that differ:
[info]       rdValue: core 0x7ffff000, model 0xfffff000
[info]     before it:
[info]       80000004  000000b7  lui ra, 0x0              ra <- 0x00000000
[info]       80000008  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000000c  04709a63  bne ra, t2, 0x80000060
[info]       80000010  00300193  addi gp, zero, 3         gp <- 0x00000003", "lw: instruction 10 (cycle 11):
[info]     core:  80000028  ff0107b7  lui a5, 0xff010          a5 <- 0x7f010000
[info]     model: 80000028  ff0107b7  lui a5, 0xff010          a5 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000018  00ff03b7  lui t2, 0xff0            t2 <- 0x00ff0000
[info]       8000001c  0ff38393  addi t2, t2, 255         t2 <- 0x00ff00ff
[info]       80000020  2a771663  bne a4, t2, 0x800002cc
[info]       80000024  00300193  addi gp, zero, 3         gp <- 0x00000003", "or: instruction 1 (cycle 2):
[info]     core:  80000004  ff0105b7  lui a1, 0xff010          a1 <- 0x7f010000
[info]     model: 80000004  ff0105b7  lui a1, 0xff010          a1 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002", "ori: instruction 1 (cycle 2):
[info]     core:  80000004  ff0106b7  lui a3, 0xff010          a3 <- 0x7f010000
[info]     model: 80000004  ff0106b7  lui a3, 0xff010          a3 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002", "sb: instruction 25 (cycle 26):
[info]     core:  8000006c  fffff0b7  lui ra, 0xfffff          ra <- 0x7ffff000
[info]     model: 8000006c  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]     fields that differ:
[info]       rdValue: core 0x7ffff000, model 0xfffff000
[info]     before it:
[info]       8000005c  40771c63  bne a4, t2, 0x80000474
[info]       80000060  00400193  addi gp, zero, 4         gp <- 0x00000004
[info]       80000064  00000117  auipc sp, 0x0            sp <- 0x80000064
[info]       80000068  43c10113  addi sp, sp, 1084        sp <- 0x800004a0", "sh: instruction 14 (cycle 15):
[info]     core:  8000003c  ffffb0b7  lui ra, 0xffffb          ra <- 0x7fffb000
[info]     model: 8000003c  ffffb0b7  lui ra, 0xffffb          ra <- 0xffffb000
[info]     fields that differ:
[info]       rdValue: core 0x7fffb000, model 0xffffb000
[info]     before it:
[info]       8000002c  4c771663  bne a4, t2, 0x800004f8
[info]       80000030  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000034  00000117  auipc sp, 0x0            sp <- 0x80000034
[info]       80000038  4ec10113  addi sp, sp, 1260        sp <- 0x80000520", "sll: instruction 28 (cycle 29):
[info]     core:  80000070  800003b7  lui t2, 0x80000          t2 <- 0x00000000
[info]     model: 80000070  800003b7  lui t2, 0x80000          t2 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000060  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000064  00100593  addi a1, zero, 1         a1 <- 0x00000001
[info]       80000068  01f00613  addi a2, zero, 31        a2 <- 0x0000001f
[info]       8000006c  00c59733  sll a4, a1, a2           a4 <- 0x80000000", "slli: instruction 23 (cycle 24):
[info]     core:  8000005c  800003b7  lui t2, 0x80000          t2 <- 0x00000000
[info]     model: 8000005c  800003b7  lui t2, 0x80000          t2 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       8000004c  22771c63  bne a4, t2, 0x80000284
[info]       80000050  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000054  00100693  addi a3, zero, 1         a3 <- 0x00000001
[info]       80000058  01f69713  slli a4, a3, 31          a4 <- 0x80000000", "slt: instruction 26 (cycle 27):
[info]     core:  80000068  ffff8637  lui a2, 0xffff8          a2 <- 0x7fff8000
[info]     model: 80000068  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]     fields that differ:
[info]       rdValue: core 0x7fff8000, model 0xffff8000
[info]     before it:
[info]       80000058  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000005c  46771663  bne a4, t2, 0x800004c8
[info]       80000060  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000064  00000593  addi a1, zero, 0         a1 <- 0x00000000", "slti: instruction 26 (cycle 27):
[info]     core:  80000068  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000068  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000058  8006a713  slti a4, a3, -2048       a4 <- 0x00000000
[info]       8000005c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000060  20771a63  bne a4, t2, 0x80000274
[info]       80000064  00700193  addi gp, zero, 7         gp <- 0x00000007", "sltiu: instruction 26 (cycle 27):
[info]     core:  80000068  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000068  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000058  8006b713  sltiu a4, a3, -2048      a4 <- 0x00000001
[info]       8000005c  00100393  addi t2, zero, 1         t2 <- 0x00000001
[info]       80000060  20771a63  bne a4, t2, 0x80000274
[info]       80000064  00700193  addi gp, zero, 7         gp <- 0x00000007", "sltu: instruction 26 (cycle 27):
[info]     core:  80000068  ffff8637  lui a2, 0xffff8          a2 <- 0x7fff8000
[info]     model: 80000068  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]     fields that differ:
[info]       rdValue: core 0x7fff8000, model 0xffff8000
[info]     before it:
[info]       80000058  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000005c  46771663  bne a4, t2, 0x800004c8
[info]       80000060  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000064  00000593  addi a1, zero, 0         a1 <- 0x00000000", "sra: instruction 1 (cycle 2):
[info]     core:  80000004  800005b7  lui a1, 0x80000          a1 <- 0x00000000
[info]     model: 80000004  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002", "srai: instruction 6 (cycle 7):
[info]     core:  80000018  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000018  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000008  4006d713  srai a4, a3, 0           a4 <- 0x00000000
[info]       8000000c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000010  2a771463  bne a4, t2, 0x800002b8
[info]       80000014  00300193  addi gp, zero, 3         gp <- 0x00000003", "srl: instruction 1 (cycle 2):
[info]     core:  80000004  800005b7  lui a1, 0x80000          a1 <- 0x00000000
[info]     model: 80000004  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002", "srli: instruction 1 (cycle 2):
[info]     core:  80000004  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000004  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002", "st_ld: instruction 147 (cycle 148):
[info]     core:  8000024c  aabbd0b7  lui ra, 0xaabbd          ra <- 0x2abbd000
[info]     model: 8000024c  aabbd0b7  lui ra, 0xaabbd          ra <- 0xaabbd000
[info]     fields that differ:
[info]       rdValue: core 0x2abbd000, model 0xaabbd000
[info]     before it:
[info]       8000023c  4a771663  bne a4, t2, 0x800006e8
[info]       80000240  01400193  addi gp, zero, 20        gp <- 0x00000014
[info]       80000244  00000117  auipc sp, 0x0            sp <- 0x80000244
[info]       80000248  4cc10113  addi sp, sp, 1228        sp <- 0x80000710", "sub: instruction 20 (cycle 21):
[info]     core:  80000050  ffff8637  lui a2, 0xffff8          a2 <- 0x7fff8000
[info]     model: 80000050  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]     fields that differ:
[info]       rdValue: core 0x7fff8000, model 0xffff8000
[info]     before it:
[info]       80000040  ffc00393  addi t2, zero, -4        t2 <- 0xfffffffc
[info]       80000044  46771e63  bne a4, t2, 0x800004c0
[info]       80000048  00500193  addi gp, zero, 5         gp <- 0x00000005
[info]       8000004c  00000593  addi a1, zero, 0         a1 <- 0x00000000", "sw: instruction 16 (cycle 17):
[info]     core:  80000044  aa00b0b7  lui ra, 0xaa00b          ra <- 0x2a00b000
[info]     model: 80000044  aa00b0b7  lui ra, 0xaa00b          ra <- 0xaa00b000
[info]     fields that differ:
[info]       rdValue: core 0x2a00b000, model 0xaa00b000
[info]     before it:
[info]       80000034  4c771863  bne a4, t2, 0x80000504
[info]       80000038  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000003c  00000117  auipc sp, 0x0            sp <- 0x8000003c
[info]       80000040  4f410113  addi sp, sp, 1268        sp <- 0x80000530", "xor: instruction 1 (cycle 2):
[info]     core:  80000004  ff0105b7  lui a1, 0xff010          a1 <- 0x7f010000
[info]     model: 80000004  ff0105b7  lui a1, 0xff010          a1 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002", "xori: instruction 4 (cycle 5):
[info]     core:  80000010  ff00f3b7  lui t2, 0xff00f          t2 <- 0x7f00f000
[info]     model: 80000010  ff00f3b7  lui t2, 0xff00f          t2 <- 0xff00f000
[info]     fields that differ:
[info]       rdValue: core 0x7f00f000, model 0xff00f000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000004  00ff16b7  lui a3, 0xff1            a3 <- 0x00ff1000
[info]       80000008  f0068693  addi a3, a3, -256        a3 <- 0x00ff0f00
[info]       8000000c  f0f6c713  xori a4, a3, -241        a4 <- 0xff00f00f") was not empty
[info]   add: instruction 20 (cycle 21):
[info]     core:  80000050  ffff8637  lui a2, 0xffff8          a2 <- 0x7fff8000
[info]     model: 80000050  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]     fields that differ:
[info]       rdValue: core 0x7fff8000, model 0xffff8000
[info]     before it:
[info]       80000040  00a00393  addi t2, zero, 10        t2 <- 0x0000000a
[info]       80000044  48771e63  bne a4, t2, 0x800004e0
[info]       80000048  00500193  addi gp, zero, 5         gp <- 0x00000005
[info]       8000004c  00000593  addi a1, zero, 0         a1 <- 0x00000000
[info]   addi: instruction 21 (cycle 22):
[info]     core:  80000054  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000054  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000044  80068713  addi a4, a3, -2048       a4 <- 0xfffff800
[info]       80000048  80000393  addi t2, zero, -2048     t2 <- 0xfffff800
[info]       8000004c  22771e63  bne a4, t2, 0x80000288
[info]       80000050  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]   and: instruction 1 (cycle 2):
[info]     core:  80000004  ff0105b7  lui a1, 0xff010          a1 <- 0x7f010000
[info]     model: 80000004  ff0105b7  lui a1, 0xff010          a1 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]   andi: instruction 1 (cycle 2):
[info]     core:  80000004  ff0106b7  lui a3, 0xff010          a3 <- 0x7f010000
[info]     model: 80000004  ff0106b7  lui a3, 0xff010          a3 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]   auipc: instruction 14 (cycle 15):
[info]     core:  80000038  ffffe3b7  lui t2, 0xffffe          t2 <- 0x7fffe000
[info]     model: 80000038  ffffe3b7  lui t2, 0xffffe          t2 <- 0xffffe000
[info]     fields that differ:
[info]       rdValue: core 0x7fffe000, model 0xffffe000
[info]     before it:
[info]       80000028  ffffe517  auipc a0, 0xffffe        a0 <- 0x7fffe028
[info]       8000002c  8fc50513  addi a0, a0, -1796       a0 <- 0x7fffd924
[info]       80000030  004005ef  jal a1, 0x80000034       a1 <- 0x80000034
[info]       80000034  40b50533  sub a0, a0, a1           a0 <- 0xffffd8f0
[info]   bgeu: instruction 55 (cycle 56):
[info]     core:  80000118  800000b7  lui ra, 0x80000          ra <- 0x00000000
[info]     model: 80000118  800000b7  lui ra, 0x80000          ra <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000104  0020f463  bgeu ra, sp, 0x8000010c
[info]       80000108  00301463  bne zero, gp, 0x80000110 pc <- 0x80000110
[info]       80000110  fe20fee3  bgeu ra, sp, 0x8000010c
[info]       80000114  00b00193  addi gp, zero, 11        gp <- 0x0000000b
[info]   bltu: instruction 37 (cycle 38):
[info]     core:  800000b8  800000b7  lui ra, 0x80000          ra <- 0x00000000
[info]     model: 800000b8  800000b7  lui ra, 0x80000          ra <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       800000a4  0020e463  bltu ra, sp, 0x800000ac
[info]       800000a8  00301463  bne zero, gp, 0x800000b0 pc <- 0x800000b0
[info]       800000b0  fe20eee3  bltu ra, sp, 0x800000ac
[info]       800000b4  00800193  addi gp, zero, 8         gp <- 0x00000008
[info]   ld_st: instruction 327 (cycle 328):
[info]     core:  8000051c  aabbd0b7  lui ra, 0xaabbd          ra <- 0x2abbd000
[info]     model: 8000051c  aabbd0b7  lui ra, 0xaabbd          ra <- 0xaabbd000
[info]     fields that differ:
[info]       rdValue: core 0x2abbd000, model 0xaabbd000
[info]     before it:
[info]       8000050c  14771ee3  bne a4, t2, 0x80000e68
[info]       80000510  01400193  addi gp, zero, 20        gp <- 0x00000014
[info]       80000514  00001117  auipc sp, 0x1            sp <- 0x80001514
[info]       80000518  97c10113  addi sp, sp, -1668       sp <- 0x80000e90
[info]   lh: instruction 24 (cycle 25):
[info]     core:  80000060  fffff7b7  lui a5, 0xfffff          a5 <- 0x7ffff000
[info]     model: 80000060  fffff7b7  lui a5, 0xfffff          a5 <- 0xfffff000
[info]     fields that differ:
[info]       rdValue: core 0x7ffff000, model 0xfffff000
[info]     before it:
[info]       80000050  000013b7  lui t2, 0x1              t2 <- 0x00001000
[info]       80000054  ff038393  addi t2, t2, -16         t2 <- 0x00000ff0
[info]       80000058  24771263  bne a4, t2, 0x8000029c
[info]       8000005c  00500193  addi gp, zero, 5         gp <- 0x00000005
[info]   lui: instruction 5 (cycle 6):
[info]     core:  80000014  fffff0b7  lui ra, 0xfffff          ra <- 0x7ffff000
[info]     model: 80000014  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]     fields that differ:
[info]       rdValue: core 0x7ffff000, model 0xfffff000
[info]     before it:
[info]       80000004  000000b7  lui ra, 0x0              ra <- 0x00000000
[info]       80000008  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000000c  04709a63  bne ra, t2, 0x80000060
[info]       80000010  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]   lw: instruction 10 (cycle 11):
[info]     core:  80000028  ff0107b7  lui a5, 0xff010          a5 <- 0x7f010000
[info]     model: 80000028  ff0107b7  lui a5, 0xff010          a5 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000018  00ff03b7  lui t2, 0xff0            t2 <- 0x00ff0000
[info]       8000001c  0ff38393  addi t2, t2, 255         t2 <- 0x00ff00ff
[info]       80000020  2a771663  bne a4, t2, 0x800002cc
[info]       80000024  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]   or: instruction 1 (cycle 2):
[info]     core:  80000004  ff0105b7  lui a1, 0xff010          a1 <- 0x7f010000
[info]     model: 80000004  ff0105b7  lui a1, 0xff010          a1 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]   ori: instruction 1 (cycle 2):
[info]     core:  80000004  ff0106b7  lui a3, 0xff010          a3 <- 0x7f010000
[info]     model: 80000004  ff0106b7  lui a3, 0xff010          a3 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]   sb: instruction 25 (cycle 26):
[info]     core:  8000006c  fffff0b7  lui ra, 0xfffff          ra <- 0x7ffff000
[info]     model: 8000006c  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]     fields that differ:
[info]       rdValue: core 0x7ffff000, model 0xfffff000
[info]     before it:
[info]       8000005c  40771c63  bne a4, t2, 0x80000474
[info]       80000060  00400193  addi gp, zero, 4         gp <- 0x00000004
[info]       80000064  00000117  auipc sp, 0x0            sp <- 0x80000064
[info]       80000068  43c10113  addi sp, sp, 1084        sp <- 0x800004a0
[info]   sh: instruction 14 (cycle 15):
[info]     core:  8000003c  ffffb0b7  lui ra, 0xffffb          ra <- 0x7fffb000
[info]     model: 8000003c  ffffb0b7  lui ra, 0xffffb          ra <- 0xffffb000
[info]     fields that differ:
[info]       rdValue: core 0x7fffb000, model 0xffffb000
[info]     before it:
[info]       8000002c  4c771663  bne a4, t2, 0x800004f8
[info]       80000030  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000034  00000117  auipc sp, 0x0            sp <- 0x80000034
[info]       80000038  4ec10113  addi sp, sp, 1260        sp <- 0x80000520
[info]   sll: instruction 28 (cycle 29):
[info]     core:  80000070  800003b7  lui t2, 0x80000          t2 <- 0x00000000
[info]     model: 80000070  800003b7  lui t2, 0x80000          t2 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000060  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000064  00100593  addi a1, zero, 1         a1 <- 0x00000001
[info]       80000068  01f00613  addi a2, zero, 31        a2 <- 0x0000001f
[info]       8000006c  00c59733  sll a4, a1, a2           a4 <- 0x80000000
[info]   slli: instruction 23 (cycle 24):
[info]     core:  8000005c  800003b7  lui t2, 0x80000          t2 <- 0x00000000
[info]     model: 8000005c  800003b7  lui t2, 0x80000          t2 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       8000004c  22771c63  bne a4, t2, 0x80000284
[info]       80000050  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000054  00100693  addi a3, zero, 1         a3 <- 0x00000001
[info]       80000058  01f69713  slli a4, a3, 31          a4 <- 0x80000000
[info]   slt: instruction 26 (cycle 27):
[info]     core:  80000068  ffff8637  lui a2, 0xffff8          a2 <- 0x7fff8000
[info]     model: 80000068  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]     fields that differ:
[info]       rdValue: core 0x7fff8000, model 0xffff8000
[info]     before it:
[info]       80000058  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000005c  46771663  bne a4, t2, 0x800004c8
[info]       80000060  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000064  00000593  addi a1, zero, 0         a1 <- 0x00000000
[info]   slti: instruction 26 (cycle 27):
[info]     core:  80000068  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000068  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000058  8006a713  slti a4, a3, -2048       a4 <- 0x00000000
[info]       8000005c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000060  20771a63  bne a4, t2, 0x80000274
[info]       80000064  00700193  addi gp, zero, 7         gp <- 0x00000007
[info]   sltiu: instruction 26 (cycle 27):
[info]     core:  80000068  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000068  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000058  8006b713  sltiu a4, a3, -2048      a4 <- 0x00000001
[info]       8000005c  00100393  addi t2, zero, 1         t2 <- 0x00000001
[info]       80000060  20771a63  bne a4, t2, 0x80000274
[info]       80000064  00700193  addi gp, zero, 7         gp <- 0x00000007
[info]   sltu: instruction 26 (cycle 27):
[info]     core:  80000068  ffff8637  lui a2, 0xffff8          a2 <- 0x7fff8000
[info]     model: 80000068  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]     fields that differ:
[info]       rdValue: core 0x7fff8000, model 0xffff8000
[info]     before it:
[info]       80000058  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000005c  46771663  bne a4, t2, 0x800004c8
[info]       80000060  00600193  addi gp, zero, 6         gp <- 0x00000006
[info]       80000064  00000593  addi a1, zero, 0         a1 <- 0x00000000
[info]   sra: instruction 1 (cycle 2):
[info]     core:  80000004  800005b7  lui a1, 0x80000          a1 <- 0x00000000
[info]     model: 80000004  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]   srai: instruction 6 (cycle 7):
[info]     core:  80000018  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000018  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000008  4006d713  srai a4, a3, 0           a4 <- 0x00000000
[info]       8000000c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000010  2a771463  bne a4, t2, 0x800002b8
[info]       80000014  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]   srl: instruction 1 (cycle 2):
[info]     core:  80000004  800005b7  lui a1, 0x80000          a1 <- 0x00000000
[info]     model: 80000004  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]   srli: instruction 1 (cycle 2):
[info]     core:  80000004  800006b7  lui a3, 0x80000          a3 <- 0x00000000
[info]     model: 80000004  800006b7  lui a3, 0x80000          a3 <- 0x80000000
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]   st_ld: instruction 147 (cycle 148):
[info]     core:  8000024c  aabbd0b7  lui ra, 0xaabbd          ra <- 0x2abbd000
[info]     model: 8000024c  aabbd0b7  lui ra, 0xaabbd          ra <- 0xaabbd000
[info]     fields that differ:
[info]       rdValue: core 0x2abbd000, model 0xaabbd000
[info]     before it:
[info]       8000023c  4a771663  bne a4, t2, 0x800006e8
[info]       80000240  01400193  addi gp, zero, 20        gp <- 0x00000014
[info]       80000244  00000117  auipc sp, 0x0            sp <- 0x80000244
[info]       80000248  4cc10113  addi sp, sp, 1228        sp <- 0x80000710
[info]   sub: instruction 20 (cycle 21):
[info]     core:  80000050  ffff8637  lui a2, 0xffff8          a2 <- 0x7fff8000
[info]     model: 80000050  ffff8637  lui a2, 0xffff8          a2 <- 0xffff8000
[info]     fields that differ:
[info]       rdValue: core 0x7fff8000, model 0xffff8000
[info]     before it:
[info]       80000040  ffc00393  addi t2, zero, -4        t2 <- 0xfffffffc
[info]       80000044  46771e63  bne a4, t2, 0x800004c0
[info]       80000048  00500193  addi gp, zero, 5         gp <- 0x00000005
[info]       8000004c  00000593  addi a1, zero, 0         a1 <- 0x00000000
[info]   sw: instruction 16 (cycle 17):
[info]     core:  80000044  aa00b0b7  lui ra, 0xaa00b          ra <- 0x2a00b000
[info]     model: 80000044  aa00b0b7  lui ra, 0xaa00b          ra <- 0xaa00b000
[info]     fields that differ:
[info]       rdValue: core 0x2a00b000, model 0xaa00b000
[info]     before it:
[info]       80000034  4c771863  bne a4, t2, 0x80000504
[info]       80000038  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000003c  00000117  auipc sp, 0x0            sp <- 0x8000003c
[info]       80000040  4f410113  addi sp, sp, 1268        sp <- 0x80000530
[info]   xor: instruction 1 (cycle 2):
[info]     core:  80000004  ff0105b7  lui a1, 0xff010          a1 <- 0x7f010000
[info]     model: 80000004  ff0105b7  lui a1, 0xff010          a1 <- 0xff010000
[info]     fields that differ:
[info]       rdValue: core 0x7f010000, model 0xff010000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]   xori: instruction 4 (cycle 5):
[info]     core:  80000010  ff00f3b7  lui t2, 0xff00f          t2 <- 0x7f00f000
[info]     model: 80000010  ff00f3b7  lui t2, 0xff00f          t2 <- 0xff00f000
[info]     fields that differ:
[info]       rdValue: core 0x7f00f000, model 0xff00f000
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000004  00ff16b7  lui a3, 0xff1            a3 <- 0x00ff1000
[info]       80000008  f0068693  addi a3, a3, -256        a3 <- 0x00ff0f00
[info]       8000000c  f0f6c713  xori a4, a3, -241        a4 <- 0xff00f00f (RiscvTestsSpec.scala:29)
[info]   + rv32ui: 10 of 40 passed
[info] Run completed in 7 seconds, 172 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.singlecycle.RiscvTestsSpec
[error] (singleCycle / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 8 s, completed Dec 21, 2026, 2:41:55 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make test-riscv-tests MUTANT=load-unsigned

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
cd /home/user/ca2026-mycpu && MUTANT=load-unsigned sbt -batch -Dmycpu.build=/home/user/ca2026-mycpu/build "singleCycle/testOnly mycpu.singlecycle.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/user/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/user/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T1 core
[info] - should pass every rv32ui test of the bootcamp (mutant load-unsigned: must fail) *** FAILED ***
[info]   List("lb: instruction 4 (cycle 5):
[info]     core:  80000010  00010703  lb a4, 0(sp)             a4 <- 0x000000ff, mem[0x800002a0] -> 0xff (1 bytes)
[info]     model: 80000010  00010703  lb a4, 0(sp)             a4 <- 0xffffffff, mem[0x800002a0] -> 0xff (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x000000ff, model 0xffffffff
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000004  fff00793  addi a5, zero, -1        a5 <- 0xffffffff
[info]       80000008  00000117  auipc sp, 0x0            sp <- 0x80000008
[info]       8000000c  29810113  addi sp, sp, 664         sp <- 0x800002a0", "ld_st: instruction 5 (cycle 6):
[info]     core:  80000014  00010703  lb a4, 0(sp)             a4 <- 0x000000dd, mem[0x80000e90] -> 0xdd (1 bytes)
[info]     model: 80000014  00010703  lb a4, 0(sp)             a4 <- 0xffffffdd, mem[0x80000e90] -> 0xdd (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x000000dd, model 0xffffffdd
[info]     before it:
[info]       80000004  00001117  auipc sp, 0x1            sp <- 0x80001004
[info]       80000008  e8c10113  addi sp, sp, -372        sp <- 0x80000e90
[info]       8000000c  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]       80000010  00110023  sb ra, 0(sp)             mem[0x80000e90] <- 0xdd (1 bytes)", "lh: instruction 11 (cycle 12):
[info]     core:  8000002c  00211703  lh a4, 2(sp)             a4 <- 0x0000ff00, mem[0x800002d2] -> 0xff00 (2 bytes)
[info]     model: 8000002c  00211703  lh a4, 2(sp)             a4 <- 0xffffff00, mem[0x800002d2] -> 0xff00 (2 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x0000ff00, model 0xffffff00
[info]     before it:
[info]       8000001c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000020  f0000793  addi a5, zero, -256      a5 <- 0xffffff00
[info]       80000024  00000117  auipc sp, 0x0            sp <- 0x80000024
[info]       80000028  2ac10113  addi sp, sp, 684         sp <- 0x800002d0", "sb: instruction 7 (cycle 8):
[info]     core:  8000001c  00010703  lb a4, 0(sp)             a4 <- 0x000000aa, mem[0x800004a0] -> 0xaa (1 bytes)
[info]     model: 8000001c  00010703  lb a4, 0(sp)             a4 <- 0xffffffaa, mem[0x800004a0] -> 0xaa (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x000000aa, model 0xffffffaa
[info]     before it:
[info]       8000000c  faa00093  addi ra, zero, -86       ra <- 0xffffffaa
[info]       80000010  00000797  auipc a5, 0x0            a5 <- 0x80000010
[info]       80000014  01478793  addi a5, a5, 20          a5 <- 0x80000024
[info]       80000018  00110023  sb ra, 0(sp)             mem[0x800004a0] <- 0xaa (1 bytes)", "sh: instruction 19 (cycle 20):
[info]     core:  80000050  00211703  lh a4, 2(sp)             a4 <- 0x0000aa00, mem[0x80000522] -> 0xaa00 (2 bytes)
[info]     model: 80000050  00211703  lh a4, 2(sp)             a4 <- 0xffffaa00, mem[0x80000522] -> 0xaa00 (2 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x0000aa00, model 0xffffaa00
[info]     before it:
[info]       80000040  a0008093  addi ra, ra, -1536       ra <- 0xffffaa00
[info]       80000044  00000797  auipc a5, 0x0            a5 <- 0x80000044
[info]       80000048  01478793  addi a5, a5, 20          a5 <- 0x80000058
[info]       8000004c  00111123  sh ra, 2(sp)             mem[0x80000522] <- 0xaa00 (2 bytes)", "st_ld: instruction 5 (cycle 6):
[info]     core:  80000014  00010703  lb a4, 0(sp)             a4 <- 0x000000dd, mem[0x80000710] -> 0xdd (1 bytes)
[info]     model: 80000014  00010703  lb a4, 0(sp)             a4 <- 0xffffffdd, mem[0x80000710] -> 0xdd (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x000000dd, model 0xffffffdd
[info]     before it:
[info]       80000004  00000117  auipc sp, 0x0            sp <- 0x80000004
[info]       80000008  70c10113  addi sp, sp, 1804        sp <- 0x80000710
[info]       8000000c  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]       80000010  00110023  sb ra, 0(sp)             mem[0x80000710] <- 0xdd (1 bytes)") was not empty
[info]   lb: instruction 4 (cycle 5):
[info]     core:  80000010  00010703  lb a4, 0(sp)             a4 <- 0x000000ff, mem[0x800002a0] -> 0xff (1 bytes)
[info]     model: 80000010  00010703  lb a4, 0(sp)             a4 <- 0xffffffff, mem[0x800002a0] -> 0xff (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x000000ff, model 0xffffffff
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000004  fff00793  addi a5, zero, -1        a5 <- 0xffffffff
[info]       80000008  00000117  auipc sp, 0x0            sp <- 0x80000008
[info]       8000000c  29810113  addi sp, sp, 664         sp <- 0x800002a0
[info]   ld_st: instruction 5 (cycle 6):
[info]     core:  80000014  00010703  lb a4, 0(sp)             a4 <- 0x000000dd, mem[0x80000e90] -> 0xdd (1 bytes)
[info]     model: 80000014  00010703  lb a4, 0(sp)             a4 <- 0xffffffdd, mem[0x80000e90] -> 0xdd (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x000000dd, model 0xffffffdd
[info]     before it:
[info]       80000004  00001117  auipc sp, 0x1            sp <- 0x80001004
[info]       80000008  e8c10113  addi sp, sp, -372        sp <- 0x80000e90
[info]       8000000c  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]       80000010  00110023  sb ra, 0(sp)             mem[0x80000e90] <- 0xdd (1 bytes)
[info]   lh: instruction 11 (cycle 12):
[info]     core:  8000002c  00211703  lh a4, 2(sp)             a4 <- 0x0000ff00, mem[0x800002d2] -> 0xff00 (2 bytes)
[info]     model: 8000002c  00211703  lh a4, 2(sp)             a4 <- 0xffffff00, mem[0x800002d2] -> 0xff00 (2 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x0000ff00, model 0xffffff00
[info]     before it:
[info]       8000001c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000020  f0000793  addi a5, zero, -256      a5 <- 0xffffff00
[info]       80000024  00000117  auipc sp, 0x0            sp <- 0x80000024
[info]       80000028  2ac10113  addi sp, sp, 684         sp <- 0x800002d0
[info]   sb: instruction 7 (cycle 8):
[info]     core:  8000001c  00010703  lb a4, 0(sp)             a4 <- 0x000000aa, mem[0x800004a0] -> 0xaa (1 bytes)
[info]     model: 8000001c  00010703  lb a4, 0(sp)             a4 <- 0xffffffaa, mem[0x800004a0] -> 0xaa (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x000000aa, model 0xffffffaa
[info]     before it:
[info]       8000000c  faa00093  addi ra, zero, -86       ra <- 0xffffffaa
[info]       80000010  00000797  auipc a5, 0x0            a5 <- 0x80000010
[info]       80000014  01478793  addi a5, a5, 20          a5 <- 0x80000024
[info]       80000018  00110023  sb ra, 0(sp)             mem[0x800004a0] <- 0xaa (1 bytes)
[info]   sh: instruction 19 (cycle 20):
[info]     core:  80000050  00211703  lh a4, 2(sp)             a4 <- 0x0000aa00, mem[0x80000522] -> 0xaa00 (2 bytes)
[info]     model: 80000050  00211703  lh a4, 2(sp)             a4 <- 0xffffaa00, mem[0x80000522] -> 0xaa00 (2 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x0000aa00, model 0xffffaa00
[info]     before it:
[info]       80000040  a0008093  addi ra, ra, -1536       ra <- 0xffffaa00
[info]       80000044  00000797  auipc a5, 0x0            a5 <- 0x80000044
[info]       80000048  01478793  addi a5, a5, 20          a5 <- 0x80000058
[info]       8000004c  00111123  sh ra, 2(sp)             mem[0x80000522] <- 0xaa00 (2 bytes)
[info]   st_ld: instruction 5 (cycle 6):
[info]     core:  80000014  00010703  lb a4, 0(sp)             a4 <- 0x000000dd, mem[0x80000710] -> 0xdd (1 bytes)
[info]     model: 80000014  00010703  lb a4, 0(sp)             a4 <- 0xffffffdd, mem[0x80000710] -> 0xdd (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x000000dd, model 0xffffffdd
[info]     before it:
[info]       80000004  00000117  auipc sp, 0x0            sp <- 0x80000004
[info]       80000008  70c10113  addi sp, sp, 1804        sp <- 0x80000710
[info]       8000000c  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]       80000010  00110023  sb ra, 0(sp)             mem[0x80000710] <- 0xdd (1 bytes) (RiscvTestsSpec.scala:29)
[info]   + rv32ui: 34 of 40 passed
[info] Run completed in 10 seconds, 964 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.singlecycle.RiscvTestsSpec
[error] (singleCycle / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 12 s, completed Dec 21, 2026, 2:42:10 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make test-riscv-tests MUTANT=store-word

<details>
<summary>Terminal output</summary>

~~~text
make: Entering directory '/home/user/ca2026-mycpu/1-single-cycle'
cd /home/user/ca2026-mycpu && MUTANT=store-word sbt -batch -Dmycpu.build=/home/user/ca2026-mycpu/build "singleCycle/testOnly mycpu.singlecycle.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/user/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/user/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T1 core
[info] - should pass every rv32ui test of the bootcamp (mutant store-word: must fail) *** FAILED ***
[info]   List("ld_st: instruction 4 (cycle 5):
[info]     core:  80000010  00110023  sb ra, 0(sp)             mem[0x80000e90] <- 0xffffffdd (4 bytes)
[info]     model: 80000010  00110023  sb ra, 0(sp)             mem[0x80000e90] <- 0xdd (1 bytes)
[info]     fields that differ:
[info]       mem.bytes: core 4, model 1
[info]       mem.data: core 0xffffffdd, model 0x000000dd
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000004  00001117  auipc sp, 0x1            sp <- 0x80001004
[info]       80000008  e8c10113  addi sp, sp, -372        sp <- 0x80000e90
[info]       8000000c  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd", "sb: instruction 6 (cycle 7):
[info]     core:  80000018  00110023  sb ra, 0(sp)             mem[0x800004a0] <- 0xffffffaa (4 bytes)
[info]     model: 80000018  00110023  sb ra, 0(sp)             mem[0x800004a0] <- 0xaa (1 bytes)
[info]     fields that differ:
[info]       mem.bytes: core 4, model 1
[info]       mem.data: core 0xffffffaa, model 0x000000aa
[info]     before it:
[info]       80000008  49c10113  addi sp, sp, 1180        sp <- 0x800004a0
[info]       8000000c  faa00093  addi ra, zero, -86       ra <- 0xffffffaa
[info]       80000010  00000797  auipc a5, 0x0            a5 <- 0x80000010
[info]       80000014  01478793  addi a5, a5, 20          a5 <- 0x80000024", "sh: instruction 6 (cycle 7):
[info]     core:  80000018  00111023  sh ra, 0(sp)             mem[0x80000520] <- 0xaa (4 bytes)
[info]     model: 80000018  00111023  sh ra, 0(sp)             mem[0x80000520] <- 0xaa (2 bytes)
[info]     fields that differ:
[info]       mem.bytes: core 4, model 2
[info]     before it:
[info]       80000008  51c10113  addi sp, sp, 1308        sp <- 0x80000520
[info]       8000000c  0aa00093  addi ra, zero, 170       ra <- 0x000000aa
[info]       80000010  00000797  auipc a5, 0x0            a5 <- 0x80000010
[info]       80000014  01478793  addi a5, a5, 20          a5 <- 0x80000024", "st_ld: instruction 4 (cycle 5):
[info]     core:  80000010  00110023  sb ra, 0(sp)             mem[0x80000710] <- 0xffffffdd (4 bytes)
[info]     model: 80000010  00110023  sb ra, 0(sp)             mem[0x80000710] <- 0xdd (1 bytes)
[info]     fields that differ:
[info]       mem.bytes: core 4, model 1
[info]       mem.data: core 0xffffffdd, model 0x000000dd
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000004  00000117  auipc sp, 0x0            sp <- 0x80000004
[info]       80000008  70c10113  addi sp, sp, 1804        sp <- 0x80000710
[info]       8000000c  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd") was not empty
[info]   ld_st: instruction 4 (cycle 5):
[info]     core:  80000010  00110023  sb ra, 0(sp)             mem[0x80000e90] <- 0xffffffdd (4 bytes)
[info]     model: 80000010  00110023  sb ra, 0(sp)             mem[0x80000e90] <- 0xdd (1 bytes)
[info]     fields that differ:
[info]       mem.bytes: core 4, model 1
[info]       mem.data: core 0xffffffdd, model 0x000000dd
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000004  00001117  auipc sp, 0x1            sp <- 0x80001004
[info]       80000008  e8c10113  addi sp, sp, -372        sp <- 0x80000e90
[info]       8000000c  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]   sb: instruction 6 (cycle 7):
[info]     core:  80000018  00110023  sb ra, 0(sp)             mem[0x800004a0] <- 0xffffffaa (4 bytes)
[info]     model: 80000018  00110023  sb ra, 0(sp)             mem[0x800004a0] <- 0xaa (1 bytes)
[info]     fields that differ:
[info]       mem.bytes: core 4, model 1
[info]       mem.data: core 0xffffffaa, model 0x000000aa
[info]     before it:
[info]       80000008  49c10113  addi sp, sp, 1180        sp <- 0x800004a0
[info]       8000000c  faa00093  addi ra, zero, -86       ra <- 0xffffffaa
[info]       80000010  00000797  auipc a5, 0x0            a5 <- 0x80000010
[info]       80000014  01478793  addi a5, a5, 20          a5 <- 0x80000024
[info]   sh: instruction 6 (cycle 7):
[info]     core:  80000018  00111023  sh ra, 0(sp)             mem[0x80000520] <- 0xaa (4 bytes)
[info]     model: 80000018  00111023  sh ra, 0(sp)             mem[0x80000520] <- 0xaa (2 bytes)
[info]     fields that differ:
[info]       mem.bytes: core 4, model 2
[info]     before it:
[info]       80000008  51c10113  addi sp, sp, 1308        sp <- 0x80000520
[info]       8000000c  0aa00093  addi ra, zero, 170       ra <- 0x000000aa
[info]       80000010  00000797  auipc a5, 0x0            a5 <- 0x80000010
[info]       80000014  01478793  addi a5, a5, 20          a5 <- 0x80000024
[info]   st_ld: instruction 4 (cycle 5):
[info]     core:  80000010  00110023  sb ra, 0(sp)             mem[0x80000710] <- 0xffffffdd (4 bytes)
[info]     model: 80000010  00110023  sb ra, 0(sp)             mem[0x80000710] <- 0xdd (1 bytes)
[info]     fields that differ:
[info]       mem.bytes: core 4, model 1
[info]       mem.data: core 0xffffffdd, model 0x000000dd
[info]     before it:
[info]       80000000  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000004  00000117  auipc sp, 0x0            sp <- 0x80000004
[info]       80000008  70c10113  addi sp, sp, 1804        sp <- 0x80000710
[info]       8000000c  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd (RiscvTestsSpec.scala:29)
[info]   + rv32ui: 36 of 40 passed
[info] Run completed in 9 seconds, 931 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.singlecycle.RiscvTestsSpec
[error] (singleCycle / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 11 s, completed Dec 21, 2026, 2:42:24 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/user/ca2026-mycpu/1-single-cycle'
~~~

</details>

### make bench · build/bench/t1.csv

~~~csv
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit
T1,single-cycle,rv32i,dhrystone,244583,244582,1.000,1163,DMIPS/MHz*1000,276699,276699,1.000,0
T1,single-cycle,rv32i,duremark,1909742,1909844,1.000,10472,DureMark/MHz*1000,1940413,1940413,1.000,0
T1,single-cycle,rv32i,qrcode-table-L,1071315,1071306,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-M,1061134,1061125,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-Q,1455952,1455943,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-H,1881639,1881630,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-L,1136205,1136196,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-M,1170105,1170096,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-Q,1576484,1576475,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-H,1972512,1972503,1.000,-,-,5951223,5951223,1.000,0
~~~
