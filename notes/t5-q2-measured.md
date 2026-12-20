# T5 Q2 - Measure the cost of three RAM wait states

I ran `qrcode-table-H` on T5 Forward with `ARCH=rv32im_zicsr` and `RAM_WAIT=3`. The prediction is recorded in `notes/t5-q2.md`. The starting point is the same T5 benchmark with `RAM_WAIT=0`. All counters and CPI values below use the HPM measurement region.

| Counter | Baseline RAM_WAIT=0 | Predicted RAM_WAIT=3 | Measured RAM_WAIT=3 | Measured minus predicted |
| --- | ---: | ---: | ---: | ---: |
| `hpm_cycles` | 1,882,120 | 5,986,459 | 4,885,212 | -1,101,247 |
| `hpm_instret` | 1,023,214 | 1,023,214 | 1,023,214 | 0 |
| `hpm1` | 176,936 | 176,936 | 176,936 | 0 |
| `hpm2` | 134,044 | 134,044 | 134,044 | 0 |
| `hpm3` | 0 | 0 | 0 | 0 |
| `hpm4` | 68,949 | 68,949 | 68,949 | 0 |
| `hpm5` | 268,088 | 268,088 | 268,088 | 0 |
| `hpm6` | 134,044 | 3,605,818 | 2,504,605 | -1,101,213 |
| `hpm7` | 210,855 | 843,420 | 843,420 | 0 |
| `hpm8` | 34 | 34 | 0 | -34 |
| HPM-region CPI | 1.839 | 5.851 | 4.774 | -1.076 |

The CPI difference is calculated before rounding.

## Results

- **Total cycles.** Three RAM wait states increased the measured total from 1,882,120 to 4,885,212 cycles. This is 1,101,247 cycles below the estimate. Both runs retired 1,023,214 instructions in the HPM region.
- **Data wait (`hpm7`).** The count increased by 632,565 cycles, exactly `3 × 210,855`. The measured value of 843,420 matches the prediction.
- **Instruction wait (`hpm6`).** The count increased by 2,370,561 cycles, below the predicted increase of 3,471,774. The estimate charged every extra fetch wait as a visible stall. The core can fetch ahead, and a cycle that also has a data-side wait is counted as `hpm7` first. These effects can hide part of the memory latency, so only the exposed instruction waits appear in `hpm6`.
- **Other events.** `hpm8` fell from 34 to zero, accounting for the remaining 34 cycles of the prediction error. Events `hpm1` through `hpm5` all match the prediction. The aggregate comparison establishes the event totals. The exact overlap on individual bus transactions is a separate timing observation.

## Waveform

I captured a short trace during the `qrcode-table-H` pass with the same Forward build and `RAM_WAIT=3`. The waveform uses the SimCtrl cycle counter. Signal values are sampled immediately before each rising clock edge.

| Transaction | AXI master | AR address | AR handshake | R handshake | Elapsed cycles |
| --- | --- | --- | ---: | ---: | ---: |
| Instruction fetch | `checker_0` | `0x800009e8` | 13,000,008 | 13,000,012 | 4 |
| Byte load | `checker_1` | `0x8000353c` | 13,000,015 | 13,000,019 | 4 |

- **Instruction fetch.** At cycle 13,000,008, `ARVALID` and `ARREADY` accept address `0x800009e8`. The `R` handshake in this same cycle completes the preceding fetch. `RVALID` is low from cycles 13,000,009 through 13,000,011. At cycle 13,000,012, `RVALID` and `RREADY` transfer `0x000e4803`, the `lbu` instruction at `0x800009e8`. The instruction master accepts the next address, `0x800009ec`, on that same edge.
- **Data load.** The `lbu` reads byte address `0x8000353e`. At cycle 13,000,015, `ARVALID` and `ARREADY` accept the aligned word address `0x8000353c`. `RVALID` is low for the next three cycles. At cycle 13,000,019, `RVALID` and `RREADY` transfer the word `0x00000101`, and the `lbu` retires at PC `0x800009e8`.

The two transfers each have three cycles with the matching response unavailable between AR and R. The timing plot is saved as `T5-Q2-RAMWait-Waveform.png`. The original trace is `build/logs/t5/q2-wave.GupC3m/T5-Q2-RAMWait.fst`. I captured it with the command below. The simulator reaches the configured cycle limit after writing the trace window.

```sh
out="$PWD/build/logs/t5/q2-wave.GupC3m"
mkdir -p "$out"
make -C 5-soc sim VARIANT=Forward ARCH=rv32im_zicsr RAM_WAIT=3 \
  "ELF=$PWD/build/sw/mycpu/rv32im_zicsr/qrcode.elf" \
  MAX_CYCLES=13000512 \
  "SIM_ARGS=+trace=$out/T5-Q2-RAMWait.fst +trace-start=13000000"
```

## Reproduction

```sh
mkdir -p build/logs/t5
out=$(mktemp -d "$PWD/build/logs/t5/q2-measured.XXXXXX")
make -C 5-soc bench-one VARIANT=Forward ARCH=rv32im_zicsr \
  RAM_WAIT=3 "BENCH_OUT=$out/Forward.csv"
awk -F, 'NR == 1 || $4 == "qrcode-table-H"' "$out/Forward.csv"
```

The measured row is in `build/logs/t5/q2-measured.oIGCDt/Forward.csv`. The zero-wait row is in `build/logs/t5/q1-measured.Kf7LSk/Forward.csv`.
