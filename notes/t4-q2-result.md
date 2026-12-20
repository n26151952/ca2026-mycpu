# Task 4 Q2 Measurement

The program and prediction are in commit `d0575257`.
Each variant ran the same eight iterations with zero memory wait states.

| Variant | Stalls per pair | Flushes per taken loop branch |
| --- | ---: | ---: |
| Stall | 2 | 2 |
| Forward | 0 | 2 |
| EarlyBranch | 0 | 1 |

All eight pairs and all seven taken loop branches matched the
prediction. Stall held the load in ID while the add was in EX and
MEM. The other variants forwarded the address to the load in EX.

The Stall waveform is in `build/logs/t4/q2-Stall.fst`.

## First measured pair on Stall

    pc=80000060 inst=006305b3 next=80000064 rd=11 val=80001a58 mem=- csr=- trap=- halt=0 mip=-
    idle 2
    pc=80000064 inst=0005a403 next=80000068 rd=8 val=00000025 mem=r:80001a58:4:00000025 csr=- trap=- halt=0 mip=-
