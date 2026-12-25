// SPDX-License-Identifier: MIT
// quiz-sine: write the routines of Problem D of the quiz here, in RV32I
// assembly. The contracts are in quiz-sine.h; the checks in main.c say what each
// routine must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// The harness gives no table: the coefficients A, B and C of quiz_sinq are yours
// to derive and to place (quiz-sine.h says how), and so is Q = 1024.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_f32_to_bf16
    .type quiz_f32_to_bf16, @function
quiz_f32_to_bf16:               # a0 = the BF16 pattern of the binary32 pattern a0 (no NaN)
    li     t0, 0x00007FFF
    srli   t1, a0, 16
    andi   t2, t1, 1
    add    a0, a0, t0
    add    a0, a0, t2
    srli   a0, a0, 16
    ret
    .size quiz_f32_to_bf16, .-quiz_f32_to_bf16

    .globl quiz_fold
    .type quiz_fold, @function
quiz_fold:                      # a0 = r (0 to Q), a1 = 1 when the sine of the angle a0 is negative
    li     t0, 1024
    srli   a1, a0, 11
    andi   a1, a1, 1
    andi   a0, a0, 2047
    ble    a0, t0, next3
    addi   t0, t0, 1024
    sub    a0, t0, a0
next3:
    ret
    .size quiz_fold, .-quiz_fold

    .globl quiz_mulq15
    .type quiz_mulq15, @function
quiz_mulq15:                    # a0 = (a0 * a1) >> 15, unsigned, the product below 2^32
    bgtu   a0, a1, noSwap
    mv    t0, a0
    mv    a0, a1
    mv    a1, t0
noSwap:
    li    t0, 0
Loop4:
    andi   t1, a1, 1
    beqz   t1, next4
    add    t0, t0, a0
next4:
    srli   a1, a1, 1
    slli   a0, a0, 1
    bnez   a1, Loop4
    srli   a0, t0, 15
    ret
    .size quiz_mulq15, .-quiz_mulq15

    .globl quiz_sinq
    .type quiz_sinq, @function
quiz_sinq:                      # a0 = P(x / Q) in Q15, x = a0 from 0 to Q
                                # u  = x << 5
                                # u2 = (u * u) >> 15
                                # t  = 20922 - ((2269 * u2) >> 15)
                                # t  = 51421 - ((u2 * t) >> 15)
                                # p  = (u * t) >> 15
    addi   sp, sp, -16
    sw     ra, 12(sp)
    slli   t2, a0, 5
    mv     a0, t2
    mv     a1, t2
    call   quiz_mulq15
    mv     t3, a0
    li     t4, 2269
    mv     a0, t3
    mv     a1, t4
    call   quiz_mulq15
    li     t5, 20922
    sub    t6, t5, a0
    mv     a0, t3
    mv     a1, t6
    call   quiz_mulq15
    li     t3, 51421
    sub    t4, t3, a0
    mv     a0, t2
    mv     a1, t4
    call   quiz_mulq15
    lw     ra, 12(sp)
    addi   sp, sp, 16
    ret
    .size quiz_sinq, .-quiz_sinq
