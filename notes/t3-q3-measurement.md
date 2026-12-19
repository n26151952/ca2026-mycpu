# T3 Q3 Measurement

Prediction commit `0a122eb` was pushed before the baseline run.
The baseline placed the nop after the final write to mcountinhibit.
For the second run, I moved the nop before that write.

| Counter | Baseline | Late freeze |
|---|---:|---:|
| mcycle | 320 | 321 |
| minstret | 48 | 49 |
| Event 1, divider busy | 272 | 272 |
| Event 2, taken branch or jump | 9 | 9 |
| Events 3 through 8, each | 0 | 0 |

Both runs matched the prediction. The extra nop took one cycle and
retired, so mcycle and minstret each increased by one. It generated
none of the eight selected events. In both runs, mcycle minus minstret
was 272, equal to the 34 waiting cycles for each of the eight divisions.

Event 2 was nine from the call to work, the seven taken loop branches,
and the return. The baseline still printed the diagnostic from the
original perf program, which expected more than 64 taken branches.
I updated that diagnostic for the shorter loop in the second run.
