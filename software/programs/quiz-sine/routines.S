// SPDX-License-Identifier: MIT

    .text

    .globl quiz_f32_to_bf16
    .type quiz_f32_to_bf16, @function
quiz_f32_to_bf16:
    srli    t0, a0, 16
    andi    t0, t0, 1
    li      t1, 0x7fff
    add     a0, a0, t1
    add     a0, a0, t0
    srli    a0, a0, 16
    ret
    .size quiz_f32_to_bf16, .-quiz_f32_to_bf16

    .globl quiz_fold
    .type quiz_fold, @function
quiz_fold:
    srli    a1, a0, 11
    andi    a1, a1, 1
    andi    a0, a0, 0x7ff
    li      t0, 1024
    bgeu    t0, a0, .Lqs_fold_done
    slli    t0, t0, 1
    sub     a0, t0, a0
.Lqs_fold_done:
    ret
    .size quiz_fold, .-quiz_fold

    .globl quiz_mulq15
    .type quiz_mulq15, @function
quiz_mulq15:
    li      t0, 0
    beqz    a1, .Lqs_mul_done
.Lqs_mul_loop:
    andi    t1, a1, 1
    beqz    t1, .Lqs_mul_skip
    add     t0, t0, a0
.Lqs_mul_skip:
    srli    a1, a1, 1
    slli    a0, a0, 1
    bnez    a1, .Lqs_mul_loop
.Lqs_mul_done:
    srli    a0, t0, 15
    ret
    .size quiz_mulq15, .-quiz_mulq15

    .globl quiz_sinq
    .type quiz_sinq, @function
quiz_sinq:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    sw      s0, 8(sp)
    sw      s1, 4(sp)

    slli    s0, a0, 5
    mv      a0, s0
    mv      a1, s0
    jal     ra, quiz_mulq15
    mv      s1, a0

    li      a1, 2269
    jal     ra, quiz_mulq15
    li      t0, 20922
    sub     a0, t0, a0

    mv      a1, s1
    jal     ra, quiz_mulq15
    li      t0, 51421
    sub     a0, t0, a0

    mv      a1, s0
    jal     ra, quiz_mulq15

    lw      s1, 4(sp)
    lw      s0, 8(sp)
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size quiz_sinq, .-quiz_sinq
