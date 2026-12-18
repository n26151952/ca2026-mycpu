// SPDX-License-Identifier: MIT

    .text

    .globl quiz_mulu
    .type quiz_mulu, @function
quiz_mulu:
    li      t0, 0
    beqz    a1, .Lqa_mulu_done
.Lqa_mulu_loop:
    andi    t1, a1, 1
    beqz    t1, .Lqa_mulu_skip
    add     t0, t0, a0
.Lqa_mulu_skip:
    srli    a1, a1, 1
    slli    a0, a0, 1
    bnez    a1, .Lqa_mulu_loop
.Lqa_mulu_done:
    mv      a0, t0
    ret
    .size quiz_mulu, .-quiz_mulu

    .globl quiz_qmul15
    .type quiz_qmul15, @function
quiz_qmul15:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    bge     a1, zero, .Lqa_qmul_ready
    sub     a1, zero, a1
    sub     a0, zero, a0
.Lqa_qmul_ready:
    jal     ra, quiz_mulu
    srai    t0, a0, 31
    li      t1, 16384
    add     a0, a0, t1
    add     a0, a0, t0
    srai    a0, a0, 15
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size quiz_qmul15, .-quiz_qmul15

    .globl quiz_udivmod
    .type quiz_udivmod, @function
quiz_udivmod:
    mv      t0, a0
    li      a0, 0
    bltu    t0, a1, .Lqa_div_done
    li      t1, 1

    srli    t2, t0, 16
    bltu    t2, a1, .Lqa_div_scale8
    slli    a1, a1, 16
    slli    t1, t1, 16
.Lqa_div_scale8:
    srli    t2, t0, 8
    bltu    t2, a1, .Lqa_div_scale4
    slli    a1, a1, 8
    slli    t1, t1, 8
.Lqa_div_scale4:
    srli    t2, t0, 4
    bltu    t2, a1, .Lqa_div_scale2
    slli    a1, a1, 4
    slli    t1, t1, 4
.Lqa_div_scale2:
    srli    t2, t0, 2
    bltu    t2, a1, .Lqa_div_scale1
    slli    a1, a1, 2
    slli    t1, t1, 2
.Lqa_div_scale1:
    srli    t2, t0, 1
    bltu    t2, a1, .Lqa_div_loop
    slli    a1, a1, 1
    slli    t1, t1, 1

.Lqa_div_loop:
    bltu    t0, a1, .Lqa_div_skip
    sub     t0, t0, a1
    or      a0, a0, t1
.Lqa_div_skip:
    srli    a1, a1, 1
    srli    t1, t1, 1
    bnez    t1, .Lqa_div_loop
.Lqa_div_done:
    mv      a1, t0
    ret
    .size quiz_udivmod, .-quiz_udivmod

    .globl quiz_isqrt
    .type quiz_isqrt, @function
quiz_isqrt:
    mv      a1, a0
    li      a0, 0
    beqz    a1, .Lqa_sqrt_done
    li      t0, 0x40000000
.Lqa_sqrt_align:
    bgeu    a1, t0, .Lqa_sqrt_loop
    srli    t0, t0, 2
    j       .Lqa_sqrt_align

.Lqa_sqrt_loop:
    add     t1, a0, t0
    srli    a0, a0, 1
    bltu    a1, t1, .Lqa_sqrt_skip
    sub     a1, a1, t1
    add     a0, a0, t0
.Lqa_sqrt_skip:
    srli    t0, t0, 2
    bnez    t0, .Lqa_sqrt_loop
.Lqa_sqrt_done:
    ret
    .size quiz_isqrt, .-quiz_isqrt

    .globl quiz_smin
    .type quiz_smin, @function
quiz_smin:
    slt     t0, a0, a1
    sub     t0, zero, t0
    xor     t1, a0, a1
    and     t1, t1, t0
    xor     a0, a1, t1
    ret
    .size quiz_smin, .-quiz_smin

    .globl quiz_clz5
    .type quiz_clz5, @function
quiz_clz5:
    li      t0, 31
    srli    t1, a0, 16
    beqz    t1, .Lqa_clz8
    mv      a0, t1
    addi    t0, t0, -16
.Lqa_clz8:
    srli    t1, a0, 8
    beqz    t1, .Lqa_clz4
    mv      a0, t1
    addi    t0, t0, -8
.Lqa_clz4:
    srli    t1, a0, 4
    beqz    t1, .Lqa_clz2
    mv      a0, t1
    addi    t0, t0, -4
.Lqa_clz2:
    srli    t1, a0, 2
    beqz    t1, .Lqa_clz1
    mv      a0, t1
    addi    t0, t0, -2
.Lqa_clz1:
    srli    a0, a0, 1
    sub     a0, t0, a0
    ret
    .size quiz_clz5, .-quiz_clz5
