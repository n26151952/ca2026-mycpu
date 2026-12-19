# T3 Q1 Measurement

The first simulation ran before the prediction was pushed. I repeated the
simulation after pushing commit `f62d7ea`. The two retire logs were identical.

The repeat used `irqdiv`, `PERIOD=2000`, `DIV_LATENCY=34`, and `TICK_DIVISOR=1`.
It finished in 144609 cycles and retired 37552 instructions.

| Timer interrupt | Cycle when mtime reached mtimecmp | Preceded instruction | Division cycles lost |
|---|---:|---|---:|
| 1 | 2054 | `0x80000118 divu` | 30 |
| 2 | 4093 | `0x8000011c xor` | 0 |
| 3 | 6132 | `0x80000118 divu` | 25 |
| 4 | 8171 | `0x8000011c xor` | 0 |
| 5 | 10210 | `0x80000118 divu` | 25 |
| 6 | 12249 | `0x8000011c xor` | 0 |

The timer interrupt records show `next=80000044`,
`trap=80000007:00000000`, and `mip=00000080`.
For the first interrupt, `mret` retired at cycle 2122. The division restarted
at cycle 2123 and retired at cycle 2157, after 34 waiting cycles.

The three interrupted divisions lost 30, 25, and 25 cycles, matching the
prediction. The full difference is 144609 - 37552 = 107057 cycles:

- 3000 checksum divisions: 102000 waiting cycles.
- 30 runtime divisions or remainders: 1020 waiting cycles.
- Three abandoned division attempts: 80 cycles.
- Two WFI waits: 1984 + 1965 cycles.
- Eight interrupt entries: 8 cycles.
