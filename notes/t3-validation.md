# Task 3 validation logs

Source revision dd9537f254. Only trailing whitespace has been removed from the command output.

### make -C 3-csr-trap test

~~~text
[info] Run completed in 17 minutes, 23 seconds.
[info] Total number of tests run: 141
[info] Suites: completed 20, aborted 0
[info] Tests: succeeded 141, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 1045 s (0:17:25.0), completed Dec 21, 2026, 7:17:35 PM
~~~

### make -C 3-csr-trap test-riscv-tests

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
cd /home/aliyah/ca2026-mycpu && MUTANT= sbt -batch -Dmycpu.build=/home/aliyah/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/aliyah/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/aliyah/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 20 seconds, 759 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 22 s, completed Dec 21, 2026, 6:54:31 PM
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap test-programs

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
PASS add (exit 0, 1 lines, cycles=573 instret=573)
PASS lw (exit 0, 1 lines, cycles=358 instret=358)
PASS beq (exit 0, 1 lines, cycles=214 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=2552643 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=26153 instret=25609)
PASS sb (exit 0, 11 lines, cycles=14664 instret=10040)
PASS strings (exit 0, 9 lines, cycles=13605 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=176923 instret=92357)
PASS jit (exit 42, 1 lines, cycles=795 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=3722192 instret=3215286)
PASS dhrystone (exit 0, 17 lines, cycles=276147 instret=272951)
PASS duremark (exit 0, 7 lines, cycles=945691 instret=940863)
PASS ecall (exit 0, 8 lines, cycles=4889 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=35528 instret=31550)
PASS irqdiv (exit 0, 4 lines, cycles=144609 instret=37552)
PASS perf (exit 0, 4 lines, cycles=17028 instret=12846)
PASS myperf (exit 0, 4 lines, cycles=12546 instret=11050)
PASS quiz-arith (exit 0, 7 lines, cycles=4048589 instret=3768293)
PASS quiz-sine (exit 0, 5 lines, cycles=5270802 instret=5267538)
PASS quiz-nn (exit 0, 7 lines, cycles=4183479 instret=4175455)
PASS quiz-enc (exit 0, 11 lines, cycles=4422771 instret=4419031)
check-model (expected): PASS (21 programs, T3, rv32im_zicsr)
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap check-rv32emu

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
PASS add (exit 0, a0 0, 1 lines, cycles=573 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=358 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=214 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2552643 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=26153 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=14664 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=13605 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=176923 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=795 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=3722192 instret=3215286)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=276147 instret=272951)
PASS duremark (exit 0, a0 0, 7 lines, cycles=945691 instret=940863)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=4048589 instret=3768293)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=5270802 instret=5267538)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=4183479 instret=4175455)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=4422771 instret=4419031)
check-model (rv32emu): PASS (16 programs, T3, rv32im_zicsr)
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap cosim-programs

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
  RUN      quicksort (+retire-log)
  RUN      sb (+retire-log)
  RUN      strings (+retire-log)
  RUN      muldiv (+retire-log)
  RUN      qrcode (+retire-log)
  RUN      dhrystone (+retire-log)
  RUN      duremark (+retire-log)
  RUN      ecall (+retire-log)
  RUN      perf (+retire-log)
  RUN      irqtrap (+retire-log)
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS quicksort: 25609 records in 26153 cycles (544 without a record) agree with the golden model, exit 0
[info] PASS sb: 10040 records in 14664 cycles (4624 without a record) agree with the golden model, exit 0
[info] PASS strings: 8573 records in 13605 cycles (5032 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92357 records in 176923 cycles (84566 without a record) agree with the golden model, exit 0
[info] PASS qrcode: 3215286 records in 3722192 cycles (506906 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 272951 records in 276147 cycles (3196 without a record) agree with the golden model, exit 0
[info] PASS duremark: 940863 records in 945691 cycles (4828 without a record) agree with the golden model, exit 0
[info] PASS ecall: 4753 records in 4889 cycles (136 without a record) agree with the golden model, exit 0
[info] PASS perf: 12846 records in 17028 cycles (4182 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 31558 records in 35528 cycles (3970 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 3768293 records in 4048589 cycles (280296 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 5267538 records in 5270802 cycles (3264 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 4175455 records in 4183479 cycles (8024 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4419031 records in 4422771 cycles (3740 without a record) agree with the golden model, exit 0
  RUN      fibonacci (+retire-log)
  RUN      jit (+retire-log)
[info] PASS fibonacci: 2552643 records in 2552643 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS jit: 795 records in 795 cycles (0 without a record) agree with the golden model, exit 42
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap check-uart

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16734 instret=16598
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11771 instret=11635
check-model (uart): PASS
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap test-riscv-tests MUTANT=sra

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
cd /home/aliyah/ca2026-mycpu && MUTANT=sra sbt -batch -Dmycpu.build=/home/aliyah/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/aliyah/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/aliyah/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant sra: must fail) *** FAILED ***
[info]   List("rv32ui-lui: instruction 10 (cycle 11):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "rv32ui-sra: instruction 13 (cycle 14):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001", "rv32ui-srai: instruction 11 (cycle 12):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000") was not empty
[info]   rv32ui-lui: instruction 10 (cycle 11):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]   rv32ui-sra: instruction 13 (cycle 14):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001
[info]   rv32ui-srai: instruction 11 (cycle 12):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 21 seconds, 831 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 24 s, completed Dec 21, 2026, 6:56:35 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap test-riscv-tests MUTANT=no-sign-fix

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
cd /home/aliyah/ca2026-mycpu && MUTANT=no-sign-fix sbt -batch -Dmycpu.build=/home/aliyah/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/aliyah/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/aliyah/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-sign-fix: must fail) *** FAILED ***
[info]   List("rv32um-div: instruction 13 (cycle 82):
[info]     core:  80000050  02c5c733  div a4, a1, a2           a4 <- 0x00000003
[info]     model: 80000050  02c5c733  div a4, a1, a2           a4 <- 0xfffffffd
[info]     fields that differ:
[info]       rdValue: core 0x00000003, model 0xfffffffd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006", "rv32um-rem: instruction 13 (cycle 82):
[info]     core:  80000050  02c5e733  rem a4, a1, a2           a4 <- 0x00000002
[info]     model: 80000050  02c5e733  rem a4, a1, a2           a4 <- 0xfffffffe
[info]     fields that differ:
[info]       rdValue: core 0x00000002, model 0xfffffffe
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006") was not empty
[info]   rv32um-div: instruction 13 (cycle 82):
[info]     core:  80000050  02c5c733  div a4, a1, a2           a4 <- 0x00000003
[info]     model: 80000050  02c5c733  div a4, a1, a2           a4 <- 0xfffffffd
[info]     fields that differ:
[info]       rdValue: core 0x00000003, model 0xfffffffd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006
[info]   rv32um-rem: instruction 13 (cycle 82):
[info]     core:  80000050  02c5e733  rem a4, a1, a2           a4 <- 0x00000002
[info]     model: 80000050  02c5e733  rem a4, a1, a2           a4 <- 0xfffffffe
[info]     fields that differ:
[info]       rdValue: core 0x00000002, model 0xfffffffe
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 6 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 22 seconds, 888 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 25 s, completed Dec 21, 2026, 6:57:06 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap test-riscv-tests MUTANT=mtip-bit5

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
cd /home/aliyah/ca2026-mycpu && MUTANT=mtip-bit5 sbt -batch -Dmycpu.build=/home/aliyah/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/aliyah/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/aliyah/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mtip-bit5: must fail) *** FAILED ***
[info]   List("t3mi-mtip: instruction 54 (cycle 55):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e0
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038", "t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records)") was not empty
[info]   t3mi-mtip: instruction 54 (cycle 55):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e0
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038
[info]   t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records) (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 1 minute, 1 second.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 64 s (0:01:04.0), completed Dec 21, 2026, 6:58:15 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap test-riscv-tests MUTANT=mret-no-mpie

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
cd /home/aliyah/ca2026-mycpu && MUTANT=mret-no-mpie sbt -batch -Dmycpu.build=/home/aliyah/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/aliyah/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/aliyah/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mret-no-mpie: must fail) *** FAILED ***
[info]   List("t3mi-mret: instruction 18 (cycle 19):
[info]     core:  80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001800
[info]     model: 80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001880
[info]     fields that differ:
[info]       rdValue: core 0x00001800, model 0x00001880
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  000022b7  lui t0, 0x2              t0 <- 0x00002000
[info]       80000018  80028293  addi t0, t0, -2048       t0 <- 0x00001800
[info]       8000001c  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000020  045a9a63  bne s5, t0, 0x80000074", "t3mi-vectored: instruction 30 (cycle 31):
[info]     core:  80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001808
[info]     model: 80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001888
[info]     fields that differ:
[info]       csr.wdata: core 0x00001808, model 0x00001888
[info]     the model had mstatus 0x1880, mie 0x008 and (sampled) mip 0x008
[info]     before it:
[info]       80000044  00100313  addi t1, zero, 1         t1 <- 0x00000001
[info]       80000048  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000004c  00800293  addi t0, zero, 8         t0 <- 0x00000008
[info]       80000050  30429073  csrrw zero, mie, t0      mie <- 0x00000008") was not empty
[info]   t3mi-mret: instruction 18 (cycle 19):
[info]     core:  80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001800
[info]     model: 80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001880
[info]     fields that differ:
[info]       rdValue: core 0x00001800, model 0x00001880
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  000022b7  lui t0, 0x2              t0 <- 0x00002000
[info]       80000018  80028293  addi t0, t0, -2048       t0 <- 0x00001800
[info]       8000001c  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000020  045a9a63  bne s5, t0, 0x80000074
[info]   t3mi-vectored: instruction 30 (cycle 31):
[info]     core:  80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001808
[info]     model: 80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001888
[info]     fields that differ:
[info]       csr.wdata: core 0x00001808, model 0x00001888
[info]     the model had mstatus 0x1880, mie 0x008 and (sampled) mip 0x008
[info]     before it:
[info]       80000044  00100313  addi t1, zero, 1         t1 <- 0x00000001
[info]       80000048  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000004c  00800293  addi t0, zero, 8         t0 <- 0x00000008
[info]       80000050  30429073  csrrw zero, mie, t0      mie <- 0x00000008 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 20 seconds, 781 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 22 s, completed Dec 21, 2026, 6:58:42 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap test-riscv-tests MUTANT=no-illegal-csr

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
cd /home/aliyah/ca2026-mycpu && MUTANT=no-illegal-csr sbt -batch -Dmycpu.build=/home/aliyah/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/aliyah/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/aliyah/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-illegal-csr: must fail) *** FAILED ***
[info]   List("t3mi-illegal: instruction 20 (cycle 21):
[info]     core:  8000002c  f1401073  csrrw zero, mhartid, zero
[info]     model: 8000002c  f1401073  csrrw zero, mhartid, zero trap: mcause 0x00000002 mtval 0xf1401073, pc <- 0x80000080
[info]     fields that differ:
[info]       nextPc: core 0x80000030, model 0x80000080
[info]       trap.valid: core false, model true
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000001c  06549063  bne s1, t0, 0x8000007c
[info]       80000020  fff00293  addi t0, zero, -1        t0 <- 0xffffffff
[info]       80000024  00300513  addi a0, zero, 3         a0 <- 0x00000003
[info]       80000028  04599a63  bne s3, t0, 0x8000007c") was not empty
[info]   t3mi-illegal: instruction 20 (cycle 21):
[info]     core:  8000002c  f1401073  csrrw zero, mhartid, zero
[info]     model: 8000002c  f1401073  csrrw zero, mhartid, zero trap: mcause 0x00000002 mtval 0xf1401073, pc <- 0x80000080
[info]     fields that differ:
[info]       nextPc: core 0x80000030, model 0x80000080
[info]       trap.valid: core false, model true
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000001c  06549063  bne s1, t0, 0x8000007c
[info]       80000020  fff00293  addi t0, zero, -1        t0 <- 0xffffffff
[info]       80000024  00300513  addi a0, zero, 3         a0 <- 0x00000003
[info]       80000028  04599a63  bne s3, t0, 0x8000007c (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 8 of 9 passed
[info] Run completed in 20 seconds, 179 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 22 s, completed Dec 21, 2026, 6:59:09 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap test-riscv-tests MUTANT=csr-always-writes

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
cd /home/aliyah/ca2026-mycpu && MUTANT=csr-always-writes sbt -batch -Dmycpu.build=/home/aliyah/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/aliyah/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/aliyah/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant csr-always-writes: must fail) *** FAILED ***
[info]   List("rv32ui-add: instruction 432 (cycle 433):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000524  0ff0000f  fence
[info]       80000528  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000052c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000530  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-addi: instruction 209 (cycle 210):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002cc  0ff0000f  fence
[info]       800002d0  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002d4  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002d8  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-and: instruction 452 (cycle 453):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800004fc  0ff0000f  fence
[info]       80000500  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000504  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000508  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-andi: instruction 165 (cycle 166):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000204  0ff0000f  fence
[info]       80000208  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000020c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000210  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-auipc: instruction 25 (cycle 26):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000088  0ff0000f  fence
[info]       8000008c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000090  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000094  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-beq: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000304  0ff0000f  fence
[info]       80000308  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000030c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000310  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-bge: instruction 276 (cycle 277):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000364  0ff0000f  fence
[info]       80000368  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000036c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000370  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-bgeu: instruction 301 (cycle 302):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000398  0ff0000f  fence
[info]       8000039c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800003a0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800003a4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-blt: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000304  0ff0000f  fence
[info]       80000308  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000030c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000310  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-bltu: instruction 283 (cycle 284):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000338  0ff0000f  fence
[info]       8000033c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000340  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000344  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-bne: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000308  0ff0000f  fence
[info]       8000030c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000310  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000314  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-jal: instruction 22 (cycle 23):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000098  0ff0000f  fence
[info]       8000009c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800000a0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800000a4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-jalr: instruction 82 (cycle 83):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000138  0ff0000f  fence
[info]       8000013c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000140  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000144  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lb: instruction 220 (cycle 221):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b0  0ff0000f  fence
[info]       800002b4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002b8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002bc  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lbu: instruction 220 (cycle 221):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b0  0ff0000f  fence
[info]       800002b4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002b8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002bc  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-ld_st: instruction 930 (cycle 931):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000eac  0ff0000f  fence
[info]       80000eb0  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000eb4  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000eb8  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lh: instruction 236 (cycle 237):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002e0  0ff0000f  fence
[info]       800002e4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002e8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002ec  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lhu: instruction 245 (cycle 246):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002fc  0ff0000f  fence
[info]       80000300  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000304  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000308  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lui: instruction 32 (cycle 33):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800000a4  0ff0000f  fence
[info]       800000a8  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800000ac  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800000b0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-lw: instruction 250 (cycle 251):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000310  0ff0000f  fence
[info]       80000314  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000318  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000031c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-or: instruction 455 (cycle 456):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000508  0ff0000f  fence
[info]       8000050c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000510  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000514  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-ori: instruction 172 (cycle 173):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000220  0ff0000f  fence
[info]       80000224  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000228  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000022c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sb: instruction 421 (cycle 422):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800004b8  0ff0000f  fence
[info]       800004bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800004c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800004c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sh: instruction 474 (cycle 475):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000053c  0ff0000f  fence
[info]       80000540  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000544  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000548  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-simple: instruction 8 (cycle 9):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000002c  0ff0000f  fence
[info]       80000030  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000034  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000038  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sll: instruction 460 (cycle 461):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000594  0ff0000f  fence
[info]       80000598  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000059c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005a0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-slli: instruction 208 (cycle 209):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002c8  0ff0000f  fence
[info]       800002cc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002d0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002d4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-slt: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-slti: instruction 204 (cycle 205):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b8  0ff0000f  fence
[info]       800002bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sltiu: instruction 204 (cycle 205):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b8  0ff0000f  fence
[info]       800002bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sltu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sra: instruction 479 (cycle 480):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800005e0  0ff0000f  fence
[info]       800005e4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800005e8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005ec  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-srai: instruction 223 (cycle 224):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002fc  0ff0000f  fence
[info]       80000300  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000304  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000308  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-srl: instruction 473 (cycle 474):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800005c8  0ff0000f  fence
[info]       800005cc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800005d0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005d4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-srli: instruction 217 (cycle 218):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002e4  0ff0000f  fence
[info]       800002e8  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002ec  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002f0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-st_ld: instruction 450 (cycle 451):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000072c  0ff0000f  fence
[info]       80000730  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000734  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000738  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sub: instruction 424 (cycle 425):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000504  0ff0000f  fence
[info]       80000508  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000050c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000510  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-sw: instruction 481 (cycle 482):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000548  0ff0000f  fence
[info]       8000054c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000550  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000554  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-xor: instruction 454 (cycle 455):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000504  0ff0000f  fence
[info]       80000508  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000050c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000510  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32ui-xori: instruction 174 (cycle 175):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000228  0ff0000f  fence
[info]       8000022c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000230  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000234  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-div: instruction 63 (cycle 238):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-divu: instruction 64 (cycle 272):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000124  0ff0000f  fence
[info]       80000128  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000012c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000130  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-mul: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-mulh: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-mulhsu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-mulhu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-rem: instruction 63 (cycle 238):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "rv32um-remu: instruction 63 (cycle 271):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010", "t3mi-ecall: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000080", "t3mi-ebreak: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003, mcause <- 0x00000003
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00100073  ebreak                   trap: mcause 0x00000003 mtval 0x80000010, pc <- 0x80000080", "t3mi-illegal: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002, mcause <- 0x00000002
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  ffffffff  .word 0xffffffff         trap: mcause 0x00000002 mtval 0xffffffff, pc <- 0x80000080", "t3mi-misaligned: instruction 7 (cycle 8):
[info]     core:  800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004, mcause <- 0x00000004
[info]     model: 800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000597  auipc a1, 0x0            a1 <- 0x80000010
[info]       80000014  06058593  addi a1, a1, 96          a1 <- 0x80000070
[info]       80000018  0025a603  lw a2, 2(a1)             trap: mcause 0x00000004 mtval 0x80000072, pc <- 0x800000c0", "t3mi-mret: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000080", "t3mi-mtip: instruction 14 (cycle 15):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000, mip <- 0x00000000
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000028  0003a303  lw t1, 0(t2)             t1 <- 0x0000000a, mem[0x0200bff8] -> 0xa (4 bytes)
[info]       8000002c  02830313  addi t1, t1, 40          t1 <- 0x00000032
[info]       80000030  0062a023  sw t1, 0(t0)             mem[0x02004000] <- 0x32 (4 bytes)
[info]       80000034  3e800693  addi a3, zero, 1000      a3 <- 0x000003e8", "t3mi-msip-meip: instruction 10 (cycle 11):
[info]     core:  80000028  344025f3  csrrs a1, mip, zero      a1 <- 0x00000808, mip <- 0x00000808
[info]     model: 80000028  344025f3  csrrs a1, mip, zero      a1 <- 0x00000808
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x808
[info]     before it:
[info]       80000018  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000001c  100012b7  lui t0, 0x10001          t0 <- 0x10001000
[info]       80000020  01c28293  addi t0, t0, 28          t0 <- 0x1000101c
[info]       80000024  0062a023  sw t1, 0(t0)             mem[0x1000101c] <- 0x1 (4 bytes)", "t3mi-vectored: instruction 9 (cycle 10):
[info]     core:  800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  0b028293  addi t0, t0, 176         t0 <- 0x800000c0
[info]       80000018  0012e293  ori t0, t0, 1            t0 <- 0x800000c1
[info]       8000001c  30529073  csrrw zero, mtvec, t0    mtvec <- 0x800000c1
[info]       80000020  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x800000c0", "t3mi-wfi: instruction 16 (cycle 112):
[info]     core:  80000040  344025f3  csrrs a1, mip, zero      a1 <- 0x00000080, mip <- 0x00000080
[info]     model: 80000040  344025f3  csrrs a1, mip, zero      a1 <- 0x00000080
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x080 and (sampled) mip 0x080
[info]     before it:
[info]       80000030  0062a023  sw t1, 0(t0)             mem[0x02004000] <- 0x6e (4 bytes)
[info]       80000034  08000293  addi t0, zero, 128       t0 <- 0x00000080
[info]       80000038  30429073  csrrw zero, mie, t0      mie <- 0x00000080
[info]       8000003c  10500073  wfi") was not empty
[info]   rv32ui-add: instruction 432 (cycle 433):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000524  0ff0000f  fence
[info]       80000528  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000052c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000530  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-addi: instruction 209 (cycle 210):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002cc  0ff0000f  fence
[info]       800002d0  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002d4  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002d8  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-and: instruction 452 (cycle 453):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800004fc  0ff0000f  fence
[info]       80000500  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000504  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000508  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-andi: instruction 165 (cycle 166):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000204  0ff0000f  fence
[info]       80000208  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000020c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000210  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-auipc: instruction 25 (cycle 26):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000088  0ff0000f  fence
[info]       8000008c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000090  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000094  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-beq: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000304  0ff0000f  fence
[info]       80000308  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000030c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000310  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-bge: instruction 276 (cycle 277):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000364  0ff0000f  fence
[info]       80000368  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000036c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000370  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-bgeu: instruction 301 (cycle 302):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000398  0ff0000f  fence
[info]       8000039c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800003a0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800003a4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-blt: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000304  0ff0000f  fence
[info]       80000308  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000030c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000310  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-bltu: instruction 283 (cycle 284):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000338  0ff0000f  fence
[info]       8000033c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000340  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000344  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-bne: instruction 258 (cycle 259):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000308  0ff0000f  fence
[info]       8000030c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000310  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000314  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-jal: instruction 22 (cycle 23):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000098  0ff0000f  fence
[info]       8000009c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800000a0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800000a4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-jalr: instruction 82 (cycle 83):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000138  0ff0000f  fence
[info]       8000013c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000140  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000144  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lb: instruction 220 (cycle 221):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b0  0ff0000f  fence
[info]       800002b4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002b8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002bc  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lbu: instruction 220 (cycle 221):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b0  0ff0000f  fence
[info]       800002b4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002b8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002bc  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-ld_st: instruction 930 (cycle 931):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000eac  0ff0000f  fence
[info]       80000eb0  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000eb4  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000eb8  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lh: instruction 236 (cycle 237):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002e0  0ff0000f  fence
[info]       800002e4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002e8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002ec  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lhu: instruction 245 (cycle 246):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002fc  0ff0000f  fence
[info]       80000300  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000304  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000308  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lui: instruction 32 (cycle 33):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800000a4  0ff0000f  fence
[info]       800000a8  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800000ac  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800000b0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-lw: instruction 250 (cycle 251):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000310  0ff0000f  fence
[info]       80000314  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000318  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000031c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-or: instruction 455 (cycle 456):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000508  0ff0000f  fence
[info]       8000050c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000510  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000514  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-ori: instruction 172 (cycle 173):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000220  0ff0000f  fence
[info]       80000224  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000228  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000022c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sb: instruction 421 (cycle 422):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800004b8  0ff0000f  fence
[info]       800004bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800004c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800004c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sh: instruction 474 (cycle 475):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000053c  0ff0000f  fence
[info]       80000540  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000544  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000548  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-simple: instruction 8 (cycle 9):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000002c  0ff0000f  fence
[info]       80000030  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000034  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000038  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sll: instruction 460 (cycle 461):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000594  0ff0000f  fence
[info]       80000598  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000059c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005a0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-slli: instruction 208 (cycle 209):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002c8  0ff0000f  fence
[info]       800002cc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002d0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002d4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-slt: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-slti: instruction 204 (cycle 205):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b8  0ff0000f  fence
[info]       800002bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sltiu: instruction 204 (cycle 205):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002b8  0ff0000f  fence
[info]       800002bc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002c0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002c4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sltu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sra: instruction 479 (cycle 480):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800005e0  0ff0000f  fence
[info]       800005e4  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800005e8  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005ec  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-srai: instruction 223 (cycle 224):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002fc  0ff0000f  fence
[info]       80000300  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000304  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000308  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-srl: instruction 473 (cycle 474):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800005c8  0ff0000f  fence
[info]       800005cc  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800005d0  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800005d4  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-srli: instruction 217 (cycle 218):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800002e4  0ff0000f  fence
[info]       800002e8  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       800002ec  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       800002f0  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-st_ld: instruction 450 (cycle 451):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000072c  0ff0000f  fence
[info]       80000730  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000734  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000738  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sub: instruction 424 (cycle 425):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000504  0ff0000f  fence
[info]       80000508  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000050c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000510  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-sw: instruction 481 (cycle 482):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000548  0ff0000f  fence
[info]       8000054c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000550  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000554  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-xor: instruction 454 (cycle 455):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000504  0ff0000f  fence
[info]       80000508  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000050c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000510  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32ui-xori: instruction 174 (cycle 175):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000228  0ff0000f  fence
[info]       8000022c  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000230  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000234  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-div: instruction 63 (cycle 238):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-divu: instruction 64 (cycle 272):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000124  0ff0000f  fence
[info]       80000128  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       8000012c  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000130  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-mul: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-mulh: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-mulhsu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-mulhu: instruction 426 (cycle 427):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000050c  0ff0000f  fence
[info]       80000510  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000514  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       80000518  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-rem: instruction 63 (cycle 238):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   rv32um-remu: instruction 63 (cycle 271):
[info]     core:  80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000010  342022f3  csrrs t0, mcause, zero   t0 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000120  0ff0000f  fence
[info]       80000124  00100193  addi gp, zero, 1         gp <- 0x00000001
[info]       80000128  00000513  addi a0, zero, 0         a0 <- 0x00000000
[info]       8000012c  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000010
[info]   t3mi-ecall: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000080
[info]   t3mi-ebreak: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003, mcause <- 0x00000003
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00100073  ebreak                   trap: mcause 0x00000003 mtval 0x80000010, pc <- 0x80000080
[info]   t3mi-illegal: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002, mcause <- 0x00000002
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  ffffffff  .word 0xffffffff         trap: mcause 0x00000002 mtval 0xffffffff, pc <- 0x80000080
[info]   t3mi-misaligned: instruction 7 (cycle 8):
[info]     core:  800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004, mcause <- 0x00000004
[info]     model: 800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000597  auipc a1, 0x0            a1 <- 0x80000010
[info]       80000014  06058593  addi a1, a1, 96          a1 <- 0x80000070
[info]       80000018  0025a603  lw a2, 2(a1)             trap: mcause 0x00000004 mtval 0x80000072, pc <- 0x800000c0
[info]   t3mi-mret: instruction 5 (cycle 6):
[info]     core:  80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000004  08028293  addi t0, t0, 128         t0 <- 0x80000080
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000080
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x80000080
[info]   t3mi-mtip: instruction 14 (cycle 15):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000, mip <- 0x00000000
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000028  0003a303  lw t1, 0(t2)             t1 <- 0x0000000a, mem[0x0200bff8] -> 0xa (4 bytes)
[info]       8000002c  02830313  addi t1, t1, 40          t1 <- 0x00000032
[info]       80000030  0062a023  sw t1, 0(t0)             mem[0x02004000] <- 0x32 (4 bytes)
[info]       80000034  3e800693  addi a3, zero, 1000      a3 <- 0x000003e8
[info]   t3mi-msip-meip: instruction 10 (cycle 11):
[info]     core:  80000028  344025f3  csrrs a1, mip, zero      a1 <- 0x00000808, mip <- 0x00000808
[info]     model: 80000028  344025f3  csrrs a1, mip, zero      a1 <- 0x00000808
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x808
[info]     before it:
[info]       80000018  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000001c  100012b7  lui t0, 0x10001          t0 <- 0x10001000
[info]       80000020  01c28293  addi t0, t0, 28          t0 <- 0x1000101c
[info]       80000024  0062a023  sw t1, 0(t0)             mem[0x1000101c] <- 0x1 (4 bytes)
[info]   t3mi-vectored: instruction 9 (cycle 10):
[info]     core:  800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b, mcause <- 0x0000000b
[info]     model: 800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x0000000b
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  0b028293  addi t0, t0, 176         t0 <- 0x800000c0
[info]       80000018  0012e293  ori t0, t0, 1            t0 <- 0x800000c1
[info]       8000001c  30529073  csrrw zero, mtvec, t0    mtvec <- 0x800000c1
[info]       80000020  00000073  ecall                    trap: mcause 0x0000000b mtval 0x00000000, pc <- 0x800000c0
[info]   t3mi-wfi: instruction 16 (cycle 112):
[info]     core:  80000040  344025f3  csrrs a1, mip, zero      a1 <- 0x00000080, mip <- 0x00000080
[info]     model: 80000040  344025f3  csrrs a1, mip, zero      a1 <- 0x00000080
[info]     fields that differ:
[info]       csr.valid: core true, model false
[info]     the model had mstatus 0x1800, mie 0x080 and (sampled) mip 0x080
[info]     before it:
[info]       80000030  0062a023  sw t1, 0(t0)             mem[0x02004000] <- 0x6e (4 bytes)
[info]       80000034  08000293  addi t0, zero, 128       t0 <- 0x00000080
[info]       80000038  30429073  csrrw zero, mie, t0      mie <- 0x00000080
[info]       8000003c  10500073  wfi (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 0 of 40 passed
[info]   + rv32um: 0 of 8 passed
[info]   + t3mi: 0 of 9 passed
[info] Run completed in 20 seconds, 643 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 22 s, completed Dec 21, 2026, 6:59:36 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

### make -C 3-csr-trap test-riscv-tests MUTANT=mtval-zero

~~~text
make: Entering directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
cd /home/aliyah/ca2026-mycpu && MUTANT=mtval-zero sbt -batch -Dmycpu.build=/home/aliyah/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/aliyah/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/aliyah/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mtval-zero: must fail) *** FAILED ***
[info]   List("t3mi-ebreak: instruction 7 (cycle 8):
[info]     core:  80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x80000010
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000010
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00100073  ebreak                   trap: mcause 0x00000003 mtval 0x80000010, pc <- 0x80000080
[info]       80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003
[info]       80000084  34102973  csrrs s2, mepc, zero     s2 <- 0x80000010", "t3mi-illegal: instruction 7 (cycle 8):
[info]     core:  80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0xffffffff
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0xffffffff
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  ffffffff  .word 0xffffffff         trap: mcause 0x00000002 mtval 0xffffffff, pc <- 0x80000080
[info]       80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002
[info]       80000084  34102973  csrrs s2, mepc, zero     s2 <- 0x80000010", "t3mi-misaligned: instruction 9 (cycle 10):
[info]     core:  800000c8  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 800000c8  343029f3  csrrs s3, mtval, zero    s3 <- 0x80000072
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000072
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  06058593  addi a1, a1, 96          a1 <- 0x80000070
[info]       80000018  0025a603  lw a2, 2(a1)             trap: mcause 0x00000004 mtval 0x80000072, pc <- 0x800000c0
[info]       800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004
[info]       800000c4  34102973  csrrs s2, mepc, zero     s2 <- 0x80000018") was not empty
[info]   t3mi-ebreak: instruction 7 (cycle 8):
[info]     core:  80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x80000010
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000010
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  00100073  ebreak                   trap: mcause 0x00000003 mtval 0x80000010, pc <- 0x80000080
[info]       80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000003
[info]       80000084  34102973  csrrs s2, mepc, zero     s2 <- 0x80000010
[info]   t3mi-illegal: instruction 7 (cycle 8):
[info]     core:  80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 80000088  343029f3  csrrs s3, mtval, zero    s3 <- 0xffffffff
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0xffffffff
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  00000a13  addi s4, zero, 0         s4 <- 0x00000000
[info]       80000010  ffffffff  .word 0xffffffff         trap: mcause 0x00000002 mtval 0xffffffff, pc <- 0x80000080
[info]       80000080  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000002
[info]       80000084  34102973  csrrs s2, mepc, zero     s2 <- 0x80000010
[info]   t3mi-misaligned: instruction 9 (cycle 10):
[info]     core:  800000c8  343029f3  csrrs s3, mtval, zero    s3 <- 0x00000000
[info]     model: 800000c8  343029f3  csrrs s3, mtval, zero    s3 <- 0x80000072
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x80000072
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  06058593  addi a1, a1, 96          a1 <- 0x80000070
[info]       80000018  0025a603  lw a2, 2(a1)             trap: mcause 0x00000004 mtval 0x80000072, pc <- 0x800000c0
[info]       800000c0  342024f3  csrrs s1, mcause, zero   s1 <- 0x00000004
[info]       800000c4  34102973  csrrs s2, mepc, zero     s2 <- 0x80000018 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 6 of 9 passed
[info] Run completed in 20 seconds, 634 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 22 s, completed Dec 21, 2026, 7:00:04 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
make: Leaving directory '/home/aliyah/ca2026-mycpu/3-csr-trap'
~~~

## ACT4 summary

`build/act4/run/mycpu-t3/summary.log` from `make -C 3-csr-trap act4`

~~~text
priv/ExceptionsSm/ExceptionsSm-00.log                     RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_m-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_m-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_s-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_s-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_u-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_u-00.S"
priv/InterruptsSm/InterruptsSm_enable_M-00.log            RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_enable_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mideleg_M-00.log  RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mideleg_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mie_M-00.log      RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mie_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mip_M-00.log      RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mip_M-00.S"
priv/InterruptsSm/InterruptsSm_trigger_M-00.log           RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_trigger_M-00.S"
priv/InterruptsSm/InterruptsSm_wfi_M-00.log               RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_wfi_M-00.S"
priv/InterruptsSm/InterruptsSm_write_stip_sstc-00.log     RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_write_stip_sstc-00.S"
priv/Sm/Sm_Zicntr-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_Zicntr-00.S"
priv/Sm/Sm_csr_insufficient_priv-00.log                   RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_insufficient_priv-00.S"
priv/Sm/Sm_csr_ro-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_ro-00.S"
priv/Sm/Sm_csr_ro-01.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_ro-01.S"
priv/Sm/Sm_inst-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_inst-00.S"
priv/Sm/Sm_mcause-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcause-00.S"
priv/Sm/Sm_mcsr_access-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_access-00.S"
priv/Sm/Sm_mcsr_addr-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_addr-00.S"
priv/Sm/Sm_mcsr_cntr-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_cntr-00.S"
priv/Sm/Sm_mcsr_walk-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-00.S"
priv/Sm/Sm_mcsr_walk-01.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-01.S"
priv/Sm/Sm_mcsr_walk-02.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-02.S"
priv/Sm/Sm_mcsr_walk-03.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-03.S"
priv/Sm/Sm_mcsr_walk-04.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-04.S"
priv/Sm/Sm_mcsr_walk-05.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-05.S"
priv/Sm/Sm_mcsr_walk-06.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-06.S"
priv/Sm/Sm_mcsr_walk-07.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-07.S"
priv/Sm/Sm_mcsr_walk-08.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-08.S"
priv/Sm/Sm_mcsr_walk-09.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-09.S"
priv/Sm/Sm_mcsr_walk-10.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-10.S"
priv/Sm/Sm_mcsr_walk-11.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-11.S"
priv/Sm/Sm_misa-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_misa-00.S"
priv/Sm/Sm_mstatus_sd-00.log                              RVCP-SUMMARY: TEST PASSED - Test File "Sm_mstatus_sd-00.S"
priv/Sm/Sm_satp_from_m-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_satp_from_m-00.S"
priv/Sm/Sm_satp_from_s-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_satp_from_s-00.S"
priv/Sm/Sm_scsr_from_m-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_scsr_from_m-00.S"
priv/Sm/Sm_shadow-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_shadow-00.S"
priv/Sm/Sm_xret-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_xret-00.S"
rv32i/I/I-add-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-add-00.S"
rv32i/I/I-addi-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-addi-00.S"
rv32i/I/I-and-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-and-00.S"
rv32i/I/I-andi-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-andi-00.S"
rv32i/I/I-auipc-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-auipc-00.S"
rv32i/I/I-beq-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-beq-00.S"
rv32i/I/I-bge-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-bge-00.S"
rv32i/I/I-bgeu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-bgeu-00.S"
rv32i/I/I-blt-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-blt-00.S"
rv32i/I/I-bltu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-bltu-00.S"
rv32i/I/I-bne-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-bne-00.S"
rv32i/I/I-fence-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-fence-00.S"
rv32i/I/I-jal-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-jal-00.S"
rv32i/I/I-jalr-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-jalr-00.S"
rv32i/I/I-lb-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lb-00.S"
rv32i/I/I-lbu-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lbu-00.S"
rv32i/I/I-lh-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lh-00.S"
rv32i/I/I-lhu-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lhu-00.S"
rv32i/I/I-lui-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lui-00.S"
rv32i/I/I-lw-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lw-00.S"
rv32i/I/I-nop-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-nop-00.S"
rv32i/I/I-or-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-or-00.S"
rv32i/I/I-ori-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-ori-00.S"
rv32i/I/I-sb-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sb-00.S"
rv32i/I/I-sh-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sh-00.S"
rv32i/I/I-sll-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sll-00.S"
rv32i/I/I-slli-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-slli-00.S"
rv32i/I/I-slt-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-slt-00.S"
rv32i/I/I-slti-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-slti-00.S"
rv32i/I/I-sltiu-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-sltiu-00.S"
rv32i/I/I-sltu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-sltu-00.S"
rv32i/I/I-sra-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sra-00.S"
rv32i/I/I-srai-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-srai-00.S"
rv32i/I/I-srl-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-srl-00.S"
rv32i/I/I-srli-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-srli-00.S"
rv32i/I/I-sub-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sub-00.S"
rv32i/I/I-sw-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sw-00.S"
rv32i/I/I-xor-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-xor-00.S"
rv32i/I/I-xori-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-xori-00.S"
rv32i/M/M-div-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-div-00.S"
rv32i/M/M-divu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-divu-00.S"
rv32i/M/M-mul-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-mul-00.S"
rv32i/M/M-mulh-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-mulh-00.S"
rv32i/M/M-mulhsu-00.log                                   RVCP-SUMMARY: TEST PASSED - Test File "M-mulhsu-00.S"
rv32i/M/M-mulhu-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "M-mulhu-00.S"
rv32i/M/M-rem-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-rem-00.S"
rv32i/M/M-remu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-remu-00.S"
rv32i/Zicntr/Zicntr-csrrc-00.log                          RVCP-SUMMARY: TEST PASSED - Test File "Zicntr-csrrc-00.S"
rv32i/Zicntr/Zicntr-csrrs-00.log                          RVCP-SUMMARY: TEST PASSED - Test File "Zicntr-csrrs-00.S"
rv32i/Zicsr/Zicsr-csrrc-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrc-00.S"
rv32i/Zicsr/Zicsr-csrrci-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrci-00.S"
rv32i/Zicsr/Zicsr-csrrs-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrs-00.S"
rv32i/Zicsr/Zicsr-csrrsi-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrsi-00.S"
rv32i/Zicsr/Zicsr-csrrw-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrw-00.S"
rv32i/Zicsr/Zicsr-csrrwi-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrwi-00.S"
rv32i/Zifencei/Zifencei-fence.i-00.log                    RVCP-SUMMARY: TEST PASSED - Test File "Zifencei-fence.i-00.S"
rv32i/Zihpm/Zihpm-csrrc-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zihpm-csrrc-00.S"
rv32i/Zihpm/Zihpm-csrrs-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zihpm-csrrs-00.S"
rv32i/Zmmul/Zmmul-mul-00.log                              RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mul-00.S"
rv32i/Zmmul/Zmmul-mulh-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulh-00.S"
rv32i/Zmmul/Zmmul-mulhsu-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulhsu-00.S"
rv32i/Zmmul/Zmmul-mulhu-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulhu-00.S"
~~~
