# T3 Q2 Measurement

Prediction commit `ce7a8da` was pushed before the run. The simulator
stamp identified it as `pred=T3.Q2@ce7a8da837`.

| Measurement | Divisor 1 | Divisor 58 |
|---|---:|---:|
| irqtrap cycles | 35528 | 699919 |
| irqtrap instret | 31550 | 525032 |
| First WFI wait | 1485 | 86932 |
| Second WFI wait | 1465 | 86927 |
| Timer interrupts during the checksum | 6 of 8 | 0 of 8 |
| perf cycles | 17028 | 17028 |
| perf instret | 12846 | 12846 |

The predicted total of 699919 cycles matched exactly. The first six
timer interrupts occurred at cycles 87000 through 522000, at intervals
of 87000 cycles. The checksum had already finished, so the program
retired many more instructions polling the tick count.

The sixth interrupt preceded the polling branch. After returning,
the branch used the earlier value and the program read mtime at cycle
522459. This made the first WFI wait one cycle shorter than my
approximate prediction. The read was still in the same timer tick.
The two WFI instructions woke at cycles 609406 and 696406.

The checksum, tick count, WFI output, and final interrupt status were
unchanged. The irqtrap perf line changed to zero of eight interrupts
during the checksum. The separate perf program and its event counts
were unchanged.

All 16 co-simulation programs agreed with the golden model at divisor 58.
Both models used the same timer divisor and advanced timer state through
cycles with and without a retired instruction.
