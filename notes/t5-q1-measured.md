# T5 Q1 - Measure the cost of the AXI4-Lite bus

I measured `qrcode-table-M` with `ARCH=rv32im_zicsr` and `RAM_WAIT=0`. `Stall` is my assigned variant. I used `Forward` for comparison. The predictions are recorded in `notes/t5-q1.md`. All values in the table are from the HPM region.

| Counter | Stall predicted | Stall measured | Forward predicted | Forward measured |
| --- | ---: | ---: | ---: | ---: |
| `hpm_cycles` | 1,509,623 | 1,505,553 | 1,158,528 | 1,158,528 |
| `hpm_instret` | 637,732 | 637,732 | 637,732 | 637,732 |
| `hpm1` | 92,548 | 92,548 | 92,548 | 92,548 |
| `hpm2` | 83,770 | 83,770 | 83,770 | 83,770 |
| `hpm3` | 0 | 0 | 0 | 0 |
| `hpm4` | 394,320 | 390,250 | 43,225 | 43,225 |
| `hpm5` | 167,540 | 167,540 | 167,540 | 167,540 |
| `hpm6` | 83,770 | 83,770 | 83,770 | 83,770 |
| `hpm7` | 133,679 | 133,679 | 133,679 | 133,679 |
| `hpm8` | 34 | 34 | 34 | 34 |
| HPM-region CPI | 2.367 | 2.361 | 1.817 | 1.817 |

## Results

- Both variants have exactly 83,770 instruction-side wait cycles and 133,679 data-side wait cycles, matching the predictions for `hpm6` and `hpm7`.
- Stall finishes 4,070 cycles below the prediction, a difference of 0.27%. Its dependency-stall count (`hpm4`) is also lower by exactly 4,070. All other HPM event counts agree with the prediction. The estimate assumed that every dependency-stall cycle from T4 would still be counted as a dependency stall on T5. A likely source of the difference is a cycle when an older memory operation is waiting for the AXI response while a younger instruction has an unresolved dependency. The event classifier counts the data wait ahead of the dependency stall, so the cycle contributes only once. The aggregate counters show the net change in `hpm4`.
- Forward matches the predicted total and every event count. Its measured `hpm4` remains 43,225, as estimated from T4.

## Reproduction

From the repository root, run one benchmark build for each variant.

```sh
mkdir -p build/logs/t5
out=$(mktemp -d "$PWD/build/logs/t5/q1-measured.XXXXXX")
for variant in Stall Forward; do
  make -C 5-soc bench-one "VARIANT=$variant" ARCH=rv32im_zicsr \
    RAM_WAIT=0 "BENCH_OUT=$out/$variant.csv"
done
awk -F, 'NR == 1 || $4 == "qrcode-table-M"' "$out/Stall.csv" "$out/Forward.csv"
```

The recorded CSV files are `build/logs/t5/q1-measured.Kf7LSk/Stall.csv` and `build/logs/t5/q1-measured.Kf7LSk/Forward.csv`.
