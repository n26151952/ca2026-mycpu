# Task 4 Q3 Measurement

The program and prediction were pushed in commit `4dd3113`
before measurement. Each run used zero memory wait states.

| Variant | Cycles | Retired instructions | CPI |
| --- | ---: | ---: | ---: |
| Stall | 78 | 32 | 2.4375 |
| Forward | 78 | 32 | 2.4375 |
| EarlyBranch | 71 | 32 | 2.2188 |

All three results matched the prediction. In every iteration,
the CSR waited two cycles for the older decrement to finish.
The dependent add then waited two cycles for the CSR to commit
in MEM. The add read the result when the CSR reached WB.

The four idle cycles are Other cycles caused by serialization.
The pipeline holds the younger add until the CSR commits, so
these cycles do not count as load-use stalls. EarlyBranch
saved one flush cycle on each of the seven taken loop branches.

The Forward waveform is in `build/logs/t4/q3-Forward.fst`.

## First measured iteration on Forward

    pc=80000054 inst=fff30313 next=80000058 rd=6 val=00000007 mem=- csr=- trap=- halt=0 mip=-
    idle 2
    pc=80000058 inst=b03022f3 next=8000005c rd=5 val=00000007 mem=- csr=- trap=- halt=0 mip=-
    idle 2
    pc=8000005c inst=00128393 next=80000060 rd=7 val=00000008 mem=- csr=- trap=- halt=0 mip=-
