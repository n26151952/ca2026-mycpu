# Task 4 Q1 Measurement

The prediction was pushed in commit `a5c8f8d` before the run.
The benchmark report is `build/q1.csv`.

## Command

    make -C 4-pipeline bench-one VARIANT=EarlyBranch I_WAIT=4 D_WAIT=3 \
      BENCH_OUT="$PWD/build/q1.csv"

## Dhrystone results

| Metric | Zero wait | Predicted | Measured |
| --- | ---: | ---: | ---: |
| HPM cycles | 321582 | 785127 | 729624 |
| HPM retired instructions | 243041 | 243041 | 243041 |
| CPI | 1.323 | 3.230 | 3.002 |
| hpm5, flush bubbles | 43509 | 43509 | 23009 |
| hpm6, instruction waits | 0 | 174036 | 139037 |
| hpm7, data waits | 0 | 289509 | 289509 |

The data wait prediction matched exactly. The 96503 RAM accesses
each added three wait cycles.

Measured hpm6 was 34999 below the prediction. Measured hpm6 plus
hpm4 was 174037, which is consistent with overlap between fetch waits
and load-use stalls. The run also counted 20500 fewer flush bubbles
and four fewer other cycles. These differences account for the
55503-cycle gap between the predicted and measured totals.

At I_WAIT=4, fetch depth 4 is below the six slots needed to sustain
one fetch per cycle on straight-line code. The measured hpm6 reflects
redirects, the fetch queue limit, and overlap with other stalls.
