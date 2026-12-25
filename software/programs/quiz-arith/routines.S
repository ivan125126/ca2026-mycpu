// SPDX-License-Identifier: MIT
// quiz-arith: write the routines of Problem C of the quiz here, in RV32I
// assembly. The contracts are in quiz-arith.h; the checks in main.c say what each
// routine must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_mulu
    .type quiz_mulu, @function
quiz_mulu:                      # a0 = a * b modulo 2^32, a = a0, b = a1
    li      t1, 0
Loop1:
    andi   t0, a0, 1
    beqz   t0, next1
    add    t1, t1, a1
next1:
    srli   a0, a0, 1
    slli   a1, a1, 1
    bnez   a0, Loop1
    mv     a0, t1
    ret
    .size quiz_mulu, .-quiz_mulu

    .globl quiz_qmul15
    .type quiz_qmul15, @function
quiz_qmul15:                    # a0 = a * b in Q15, rounded, a tie away from zero
    li     t0, 0
    li     t2, 16384
    li     t5, 0x80000000
Loop2:
    andi   t1, a0, 1
    beqz   t1, next2
    add    t0, t0, a1
next2:
    srli   a0, a0, 1
    slli   a1, a1, 1
    bnez   a0, Loop2
    and    t3, t0, t5
    add   t0, t0, t2
    beqz   t3, next2a
    addi    t0, t0, -1
next2a:
    srai   a0, t0, 15
    ret
    .size quiz_qmul15, .-quiz_qmul15

    .globl quiz_udivmod
    .type quiz_udivmod, @function
quiz_udivmod:                   # a0 = n / d, a1 = n % d (unsigned, d != 0)
    li      t0, 0
    mv     t1, a0   // t1 = n
    mv     t2, a1   // t2 = d
    li     t3, 0    // t3 = remainder
    li     t5, 32   // t5 = count
Loop3:
    slli   t0, t0, 1
    slli   t3, t3, 1
    srli   t4, t1, 31
    or     t3, t3, t4
    slli   t1, t1, 1
    bltu   t3, t2, next3
    sub    t3, t3, t2
    addi   t0, t0, 1
next3:
    addi   t5, t5, -1
    bnez   t5, Loop3
    mv     a0, t0
    mv     a1, t3
    ret
    .size quiz_udivmod, .-quiz_udivmod

    .globl quiz_isqrt
    .type quiz_isqrt, @function
quiz_isqrt:                     # a0 = floor(sqrt(x)), a1 = x - a0 * a0
    li      t0, 0               # t0 = q
    mv      t1, a0              # t1 = r
    li      t2, 16              # t2 = bit position + 1
    li      t3, 0x40000000      # t3 = b^2
    li      t4, 0x8000          # t4 = b
Loop4:
    beq     t2, zero, next7
    sll     t5, t0, t2
    add     t5, t5, t3
    bltu    t1, t5, next6
    sub     t1, t1, t5
    add     t0, t0, t4
next6:
    addi    t2, t2, -1
    srli    t3, t3, 2
    srli    t4, t4, 1
    j       Loop4
next7:
    mv      a1, t1
    mv      a0, t0
    ret
    .size quiz_isqrt, .-quiz_isqrt

    .globl quiz_smin
    .type quiz_smin, @function
quiz_smin:                      # a0 = the smaller of a0 and a1 (signed)
    bge    a1, a0, next4
    mv     a0, a1
next4:
    ret
    .size quiz_smin, .-quiz_smin

    .globl quiz_clz5
    .type quiz_clz5, @function
quiz_clz5:                      # a0 = the leading zeros of a0 (a0 != 0)
    li     t0, 0
    li     t1, 0x80000000
Loop5:
    and    t2, t1, a0
    bnez   t2, next5
    addi   t0, t0, 1
    srli   t1, t1, 1
    j        Loop5
next5:
    mv     a0, t0
    ret
    .size quiz_clz5, .-quiz_clz5
