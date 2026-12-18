// SPDX-License-Identifier: MIT

    .text

    .globl quiz_rank
    .type quiz_rank, @function
quiz_rank:
    slli    t0, a0, 3
    add     t0, t0, a0
    slli    t1, t0, 7
    slli    t2, t0, 2
    add     a0, a1, t0
    add     a0, a0, t1
    add     a0, a0, t2
    ret
    .size quiz_rank, .-quiz_rank

    .globl quiz_slot
    .type quiz_slot, @function
quiz_slot:
    slli    t0, a0, 7
    slli    t1, a0, 2
    slli    t2, a0, 1
    add     t0, t0, t1
    sub     t0, t0, t2
    lui     a0, %hi(quiz_states)
    addi    a0, a0, %lo(quiz_states)
    add     a0, a0, t0
    ret
    .size quiz_slot, .-quiz_slot

    .globl quiz_state_copy
    .type quiz_state_copy, @function
quiz_state_copy:
    lui     t0, %hi(quiz_states)
    addi    t0, t0, %lo(quiz_states)

    slli    t1, a0, 7
    slli    t2, a0, 1
    add     t1, t1, t2
    add     a0, t0, t1

    slli    t1, a1, 7
    slli    t2, a1, 1
    add     t1, t1, t2
    add     a1, t0, t1

    addi    t0, a1, 128
.Lqnn_copy_words:
    lw      t1, 0(a1)
    lw      t2, 4(a1)
    lw      t3, 8(a1)
    lw      t4, 12(a1)
    sw      t1, 0(a0)
    sw      t2, 4(a0)
    sw      t3, 8(a0)
    sw      t4, 12(a0)
    addi    a0, a0, 16
    addi    a1, a1, 16
    bne     a1, t0, .Lqnn_copy_words

    lhu     t1, 0(a1)
    sh      t1, 0(a0)
    ret
    .size quiz_state_copy, .-quiz_state_copy

    .globl quiz_mul16
    .type quiz_mul16, @function
quiz_mul16:
    bge     a1, zero, .Lqnn_mul_ready
    sub     a1, zero, a1
    sub     a0, zero, a0
.Lqnn_mul_ready:
    li      t0, 0
    beqz    a1, .Lqnn_mul_done
.Lqnn_mul_loop:
    andi    t1, a1, 1
    beqz    t1, .Lqnn_mul_skip
    add     t0, t0, a0
.Lqnn_mul_skip:
    srli    a1, a1, 1
    slli    a0, a0, 1
    bnez    a1, .Lqnn_mul_loop
.Lqnn_mul_done:
    mv      a0, t0
    ret
    .size quiz_mul16, .-quiz_mul16

    .globl quiz_net
    .type quiz_net, @function
quiz_net:
    addi    sp, sp, -32
    sw      ra, 28(sp)
    sw      s0, 24(sp)
    sw      s1, 20(sp)
    sw      s2, 16(sp)
    sw      s3, 12(sp)
    sw      s4, 8(sp)
    sw      s5, 4(sp)

    mv      s0, a0
    mv      s1, a1
    addi    s2, a1, 50
    addi    s4, a1, 16
    lh      s3, 48(a1)
    slli    s3, s3, 12

.Lqnn_net_loop:
    lh      a0, 0(s1)
    mv      a1, s0
    jal     ra, quiz_mul16
    srai    a0, a0, 12
    lh      t0, 16(s1)
    add     t0, a0, t0

    li      t1, 16384
    add     t0, t0, t1
    bge     t0, zero, .Lqnn_net_nonnegative
    li      t0, 0
.Lqnn_net_nonnegative:
    srli    t1, t0, 15
    beqz    t1, .Lqnn_net_clamped
    li      t0, 32767
.Lqnn_net_clamped:
    srli    t1, t0, 10
    slli    t1, t1, 1
    add     t1, s2, t1
    lh      s5, 0(t1)
    lh      a0, 2(t1)
    sub     a0, a0, s5
    andi    a1, t0, 1023
    jal     ra, quiz_mul16
    srai    a0, a0, 10
    add     a1, a0, s5

    lh      a0, 32(s1)
    jal     ra, quiz_mul16
    add     s3, s3, a0
    addi    s1, s1, 2
    bne     s1, s4, .Lqnn_net_loop

    srai    a0, s3, 12
    lw      s5, 4(sp)
    lw      s4, 8(sp)
    lw      s3, 12(sp)
    lw      s2, 16(sp)
    lw      s1, 20(sp)
    lw      s0, 24(sp)
    lw      ra, 28(sp)
    addi    sp, sp, 32
    ret
    .size quiz_net, .-quiz_net

    .globl quiz_dfs
    .type quiz_dfs, @function
quiz_dfs:
    beqz    a0, .Lqnn_dfs_base
    addi    sp, sp, -16
    sw      ra, 12(sp)
    xor     t0, a1, a0
    sw      t0, 8(sp)
    addi    a0, a0, -1
    jal     ra, quiz_dfs
    lw      t0, 8(sp)
    lw      ra, 12(sp)
    add     a0, a0, t0
    addi    sp, sp, 16
    ret
.Lqnn_dfs_base:
    mv      a0, a1
    ret
    .size quiz_dfs, .-quiz_dfs
