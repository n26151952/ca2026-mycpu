// SPDX-License-Identifier: MIT
// quiz-enc: RV32I instruction builders. Each routine returns the word in a0.

    .text

    .globl quiz_mk_i
    .type quiz_mk_i, @function
quiz_mk_i:                      # a0 = opcode, a1 = funct3, a2 = rd, a3 = rs1, a4 = imm
    slli    a1, a1, 12          # funct3 -> w[14:12]
    slli    a2, a2, 7           # rd     -> w[11:7]
    slli    a3, a3, 15          # rs1    -> w[19:15]
    slli    a4, a4, 20          # imm 低 12 位 -> w[31:20]
    or      a0, a0, a1
    or      a0, a0, a2
    or      a0, a0, a3
    or      a0, a0, a4
    ret
    .size quiz_mk_i, .-quiz_mk_i

    .globl quiz_mk_s
    .type quiz_mk_s, @function
quiz_mk_s:                      # a0 = funct3, a1 = rs1, a2 = rs2, a3 = imm
    andi    t0, a3, 0x1f
    slli    t0, t0, 7           # imm[4:0]  -> w[11:7]
    srli    t1, a3, 5
    slli    t1, t1, 25          # imm[11:5] -> w[31:25]
    slli    a0, a0, 12
    slli    a1, a1, 15
    slli    a2, a2, 20
    or      a0, a0, a1
    or      a0, a0, a2
    or      a0, a0, t0
    or      a0, a0, t1
    ori     a0, a0, 0x23        # Store 的 opcode
    ret
    .size quiz_mk_s, .-quiz_mk_s

    .globl quiz_mk_b
    .type quiz_mk_b, @function
quiz_mk_b:                      # a0 = funct3, a1 = rs1, a2 = rs2, a3 = off
    srli    t0, a3, 12
    slli    t0, t0, 31          # off[12]   -> w[31]
    andi    t1, a3, 0x7e0
    slli    t1, t1, 20          # off[10:5] -> w[30:25]

    srli    t2, a3, 11
    andi    t2, t2, 1           # 先取出 off[11]
    andi    t3, a3, 0x1e        # 取出 off[4:1]
    or      t2, t2, t3
    slli    t2, t2, 7           # 兩塊一起放到 w[7] 和 w[11:8]

    slli    a0, a0, 12
    slli    a1, a1, 15
    slli    a2, a2, 20
    or      a0, a0, a1
    or      a0, a0, a2
    or      a0, a0, t0
    or      a0, a0, t1
    or      a0, a0, t2
    ori     a0, a0, 0x63        # Branch 的 opcode
    ret
    .size quiz_mk_b, .-quiz_mk_b

    .globl quiz_mk_j
    .type quiz_mk_j, @function
quiz_mk_j:                      # a0 = rd, a1 = off
    srli    t0, a1, 11          # 把 off[11] 移到最低位
    srli    t1, t0, 9
    slli    t1, t1, 31          # off[20]   -> w[31]

    andi    t2, a1, 0x7fe       # 取出 off[10:1]
    andi    t3, t0, 1           # 取出 off[11]
    or      t2, t2, t3
    slli    t2, t2, 20          # 兩塊一起放到 w[30:21] 和 w[20]

    andi    t3, t0, 0x1fe
    slli    t3, t3, 11          # off[19:12] -> w[19:12]

    slli    a0, a0, 7           # rd -> w[11:7]
    or      a0, a0, t1
    or      a0, a0, t2
    or      a0, a0, t3
    ori     a0, a0, 0x6f        # JAL 的 opcode
    ret
    .size quiz_mk_j, .-quiz_mk_j

    .globl quiz_mk_u
    .type quiz_mk_u, @function
quiz_mk_u:                      # a0 = opcode, a1 = rd, a2 = imm20
    slli    a1, a1, 7           # rd    -> w[11:7]
    slli    a2, a2, 12          # imm20 -> w[31:12]
    or      a0, a0, a1
    or      a0, a0, a2
    ret
    .size quiz_mk_u, .-quiz_mk_u
