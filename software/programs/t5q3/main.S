    .option norvc
    .option norelax
    .option nopic

    .section .text, "ax", @progbits
    .balign 4
    .globl _start
    .globl ram_store
    .globl putc_store

_start:
    la   t0, ram_word
    li   t1, 46
    li   t2, 64
ram_store:
    sw   t1, 0(t0)
    addi t2, t2, -1
    bnez t2, ram_store

    li   t0, 0x10001004
    li   t2, 64
putc_store:
    sw   t1, 0(t0)
    addi t2, t2, -1
    bnez t2, putc_store

    li   t0, 0x10001000
    sw   zero, 0(t0)
1:
    j    1b

    .section .data, "aw", @progbits
    .balign 4
ram_word:
    .word 0
