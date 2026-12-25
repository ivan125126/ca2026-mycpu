// SPDX-License-Identifier: MIT
// quiz-nn: write the routines of Problem E of the quiz here, in RV32I assembly.
// The contracts are in quiz-nn.h; the checks in main.c say what each routine
// must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// quiz_states (the array of states) is defined by main.c: use
// lui/addi with %hi(quiz_states) and %lo(quiz_states). The tables of the network
// come in through the pointer in a1 of quiz_net.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_rank
    .type quiz_rank, @function
quiz_rank:                      # a0 = p * 1197 + o, p = a0, o = a1
    slli      t0, a0, 3
    add       a0, t0, a0
    slli      t0, a0, 2
    add       a0, t0, a0
    slli      t0, t0, 5
    add       a0, t0, a0
    add       a0, a0, a1
    ret
    .size quiz_rank, .-quiz_rank

    .globl quiz_slot
    .type quiz_slot, @function
quiz_slot:                      # a0 = quiz_states + 130 * i, i = a0
    lui      t0, %hi(quiz_states)
    addi     t0, t0, %lo(quiz_states)
    slli     a0, a0, 1
    slli     t1, a0, 6
    add      a0, t0, a0
    add      a0, a0, t1
    ret
    .size quiz_slot, .-quiz_slot

    .globl quiz_state_copy
    .type quiz_state_copy, @function
quiz_state_copy:                # element dst = element src, dst = a0, src = a1 (even)
    lui      t0, %hi(quiz_states)
    addi     t0, t0, %lo(quiz_states)
    slli     t1, a0, 1
    slli     t2, a1, 1
    slli     t3, t1, 6
    slli     t4, t2, 6
    add      t1, t0, t1
    add      t1, t1, t3
    add      t2, t0, t2
    add      t2, t2, t4
    lw       t3, 0(t2)
    sw       t3, 0(t1)
    lw       t3, 4(t2)
    sw       t3, 4(t1)
    lw       t3, 8(t2)
    sw       t3, 8(t1)
    lw       t3, 12(t2)
    sw       t3, 12(t1)
    lw       t3, 16(t2)
    sw       t3, 16(t1)
    lw       t3, 20(t2)
    sw       t3, 20(t1)
    lw       t3, 24(t2)
    sw       t3, 24(t1)
    lw       t3, 28(t2)
    sw       t3, 28(t1)
    lw       t3, 32(t2)
    sw       t3, 32(t1)
    lw       t3, 36(t2)
    sw       t3, 36(t1)
    lw       t3, 40(t2)
    sw       t3, 40(t1)
    lw       t3, 44(t2)
    sw       t3, 44(t1)
    lw       t3, 48(t2)
    sw       t3, 48(t1)
    lw       t3, 52(t2)
    sw       t3, 52(t1)
    lw       t3, 56(t2)
    sw       t3, 56(t1)
    lw       t3, 60(t2)
    sw       t3, 60(t1)
    lw       t3, 64(t2)
    sw       t3, 64(t1)
    lw       t3, 68(t2)
    sw       t3, 68(t1)
    lw       t3, 72(t2)
    sw       t3, 72(t1)
    lw       t3, 76(t2)
    sw       t3, 76(t1)
    lw       t3, 80(t2)
    sw       t3, 80(t1)
    lw       t3, 84(t2)
    sw       t3, 84(t1)
    lw       t3, 88(t2)
    sw       t3, 88(t1)
    lw       t3, 92(t2)
    sw       t3, 92(t1)
    lw       t3, 96(t2)
    sw       t3, 96(t1)
    lw       t3, 100(t2)
    sw       t3, 100(t1)
    lw       t3, 104(t2)
    sw       t3, 104(t1)
    lw       t3, 108(t2)
    sw       t3, 108(t1)
    lw       t3, 112(t2)
    sw       t3, 112(t1)
    lw       t3, 116(t2)
    sw       t3, 116(t1)
    lw       t3, 120(t2)
    sw       t3, 120(t1)
    lw       t3, 124(t2)
    sw       t3, 124(t1)
    lh       t3, 128(t2)
    sh       t3, 128(t1)
    ret
    .size quiz_state_copy, .-quiz_state_copy

    .globl quiz_mul16
    .type quiz_mul16, @function
quiz_mul16:                     # a0 = a * b, a = a0, b = a1 from -4096 to 4096
    li      t3, 0xffffffff
    li      t2, 0
    bgt   a0, zero, noNegA
    xor   a0, a0, t3
    addi  a0, a0, 1
    li    t2, 1
noNegA:
    bgt   a1, zero, noNegB
    xor   a1, a1, t3
    addi  a1, a1, 1
    xori   t2, t2, 1
noNegB:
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
    beqz   t2, noNeg
    xor    t0, t0, t3
    addi   t0, t0, 1
noNeg:
    mv     a0, t0
    ret
    .size quiz_mul16, .-quiz_mul16

    .globl quiz_net
    .type quiz_net, @function
quiz_net:                       # a0 = the sine of u in Q4.12, u = a0, tables at a1
    addi    sp, sp, -16
    sw      ra, 12(sp)
    sw      s0, 8(sp)
    sw      s1, 4(sp)
    sw      s2, 0(sp)
    mv      s0, a0              # s0 = u
    mv      s1, a1              # s1 = tables
    li      t4, 8               # t4 = j
    lh      t5, 48(s1)          # t5 = acc
    slli    t5, t5, 12
    mv      a3, s1          # a3 = W[j] index
    li      s2, 16384
    li      a7, 32767
Loop5:
    lh      a0, 0(a3)          # a0 = W[j]
    mv      a1, s0              # a1 = u
    call    quiz_mul16
    srai    a0, a0, 12
    lh      t6, 16(a3)          # t6 = b[j]
    add     a0, a0, t6
    add     a0, a0, s2
    bge     a0, zero, positive
    li      a0, 0
positive:
    blt     a0, a7, negative
    li      a0, 32767
negative:
    andi    a1, a0, 1023
    srai    a0, a0, 10
    slli    a0, a0, 1
    add     a0, a0, s1
    lh      a5, 50(a0)
    lh      a6, 52(a0)
    sub     a0, a6, a5
    call    quiz_mul16
    srai    a0, a0, 10
    add     a0, a0, a5
    mv      a1, a0
    lh      a0, 32(a3)          # t6 = V[j]
    call    quiz_mul16
    add     t5, t5, a0
    addi    t4, t4, -1
    addi    a3, a3, 2
    bnez    t4, Loop5
next5:
    srai    a0, t5, 12
    lw      s2, 0(sp)
    lw      s1, 4(sp)
    lw      s0, 8(sp)
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size quiz_net, .-quiz_net

    .globl quiz_dfs
    .type quiz_dfs, @function
quiz_dfs:                       # a0 = sum over m = n..0 of (x ^ m), n = a0, x = a1
    beqz  a0, next6
    addi  sp, sp, -16
    sw    ra, 12(sp)
    sw    s0, 8(sp)
    xor   s0, a0, a1
    addi  a0, a0, -1
    call  quiz_dfs
    add   a0, a0, s0
    lw    s0, 8(sp)
    lw    ra, 12(sp)
    addi  sp, sp, 16
    ret
next6:
    mv    a0, a1
    ret
    .size quiz_dfs, .-quiz_dfs
