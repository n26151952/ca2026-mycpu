// SPDX-License-Identifier: MIT
    .text
    .globl main
    .type main, @function
main:
    csrsi mcountinhibit, 8
    li    t0, 7
    csrw  mhpmcounter3, t0
    li    t1, 8

q3_loop:
    addi  t1, t1, -1
q3_csr:
    csrr  t0, mhpmcounter3
q3_consumer:
    addi  t2, t0, 1
q3_branch:
    bnez  t1, q3_loop

    addi  t0, t2, -8
    snez  a0, t0
    ret
    .size main, .-main
