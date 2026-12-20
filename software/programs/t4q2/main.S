// SPDX-License-Identifier: MIT
    .text
    .globl main
    .type main, @function
main:
    addi sp, sp, -16
    sw   s0, 12(sp)
    la   t0, q2_word
    srli t1, t0, 1
    li   t2, 8

q2_loop:
    addi t2, t2, -1
q2_add:
    add  a1, t1, t1
q2_load:
    lw   s0, 0(a1)
q2_branch:
    bnez t2, q2_loop

    addi t0, s0, -37
    snez a0, t0
    lw   s0, 12(sp)
    addi sp, sp, 16
    ret
    .size main, .-main

    .section .rodata
    .balign 4
q2_word:
    .word 37
