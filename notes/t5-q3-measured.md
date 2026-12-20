# T5 Q3 - Measuring RAM and PUTC stores

I pushed my prediction and test program in `da6a295` before running the simulation.
I used T5 Forward with `ARCH=rv32im_zicsr` and `RAM_WAIT=0`. Each loop ran
`sw`, `addi` and `bnez` 64 times. Both wrote the word `0x0000002e` with
all four byte lanes enabled. SimCtrl printed 64 dots.

## Cycles per store

I took the difference between the last and first store retirement cycles
and divided by 63. Each interval includes one taken branch. This excludes
initialization, the final untaken branch and the switch between loops.

| Target | First retirement | Last retirement | Prediction | Measured | Error |
| --- | ---: | ---: | ---: | ---: | ---: |
| RAM at `0x80000040` | 26 | 467 | 7 | (467 - 26) / 63 = 7 | 0 |
| PUTC at `0x10001004` | 475 | 979 | 8 | (979 - 475) / 63 = 8 | 0 |

All 63 intervals in each loop matched the prediction. PUTC took one extra
cycle per iteration, or 14.3% more. The whole run took 985 cycles and
retired 400 instructions, including setup and exit.

## One PUTC write

I sampled the VCD immediately before each rising edge. The table uses the
SimCtrl cycle counter. The retirement log counts the first cycle as 1, so
the transfer at cycle 474 appears as retirement 475 in the log.

Each pair below is VALID/READY. Only 1/1 transfers a payload. The master
is `d_master` and the device bridge is `shell_2` on crossbar output 3.

| Cycle | Master AW | Master W | Master B | Bridge AW | Bridge W | Bridge B | Device request | PUTC valid |
| ---: | --- | --- | --- | --- | --- | --- | --- | ---: |
| 472 | 1/1 | 1/1 | 0/1 | 1/1 | 1/1 | 0/0 | 0/1 | 0 |
| 473 | 0/0 | 0/0 | 0/1 | 0/0 | 0/0 | 0/1 | 1/1 | 1 |
| 474 | 0/0 | 0/0 | 1/1 | 0/1 | 0/1 | 1/1 | 0/1 | 0 |

- At 472, the bridge accepts the address and data together. The master's
  BREADY is already high, but there is no response yet.
- At 473, MemPortSlave presents the buffered write to SimCtrl. The device
  accepts it, asserts its response valid and emits the dot in this cycle.
- At 474, the bridge returns OKAY on B. The master accepts it immediately.
  The bridge can accept another address and data, but neither is valid.

## Where the extra cycle goes

The first RAM write transfers AW and W at cycle 24 and B at 25. The first
PUTC write transfers AW and W at 472 and B at 474. I checked all 64 writes
to each target. RAM always returned B one cycle after AW/W, and PUTC
always returned B two cycles after AW/W.

The crossbar routes each request and its response in the same cycles at
both ends in this run. READY can differ between ports when there is no
transfer. The extra cycle comes from the device access inside MemPortSlave.
Both loops have the same six remaining cycles per iteration, consistent
with three instructions, two flush bubbles and one fetch wait.

I used `cycles-per-store.csv` and `T5-Q3-PUTC.vcd` from run
`q3-store.hwLvxf` for the interval and handshake checks.
