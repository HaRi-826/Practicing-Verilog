# Learning to Write Verilog Testbenches

My exercises from learning Verilog verification from scratch, using plain Verilog-2001, Icarus Verilog and GTKWave. Each lesson adds one idea, building from driving a half adder to a self-checking, randomised testbench.

## Lessons

| # | Topic | Exercise (DUT) | Testbench | Waveform file |
|---|---|---|---|---|
| 1 | Testbench basics | `half_adder` | `half_adder_tb.v` | `half_adder.vcd` |
| 2 | Delays and `$monitor` | `nor_gate` | `nor_gate_tb.v` | none |
| 3 | Waveforms | `max4` | `max4_tb.v` | `max4.vcd` |
| 4 | Self-checking tests | `adder4` | `adder4_tb.v` | none |
| 5 | Sequential logic | `decade_counter` | `decade_counter_tb.v` | `decade_counter.vcd` |
| 6 | Reference models and `$random` | `absdiff` | `absdiff_tb.v` | `ad.vcd` |

## Requirements

- [Icarus Verilog](https://github.com/steveicarus/iverilog) (`iverilog`, `vvp`)
- [GTKWave](https://gtkwave.sourceforge.net/)

On Debian or Ubuntu:

```bash
sudo apt update
sudo apt install iverilog gtkwave
```

## Running an exercise

Go into the exercise's folder, then compile and simulate. For example, for the half adder:

```bash
iverilog -g2001 -Wall -o sim half_adder.v half_adder_tb.v
vvp sim
```

For another exercise, swap in its two file names. Where the table lists a waveform file, open it with:

```bash
gtkwave half_adder.vcd
```

In GTKWave, select the testbench in the tree, append the signals, then click **Zoom Fit**.

## How a testbench is built

A testbench is a lab bench written in Verilog. It has no ports, because nothing exists outside it.

| Lab bench | Verilog |
|---|---|
| Chip under test | DUT instance |
| Signal generator knobs | `reg` (driven by the testbench) |
| Oscilloscope probes | `wire` (driven by the DUT) |
| Test procedure | `initial` block or `task` |
| Logbook | `$display`, `$monitor` |
| Scope screen | `$dumpfile`, `$dumpvars` |

## Lesson notes

### 1. Testbench basics (half adder)

Applies all four input combinations, holding each for 10 ns, and prints `sum` and `carry`.

- Named port connections (`.sum(s)`) allow testbench and DUT names to differ.
- The basic pattern is **drive, wait, observe**.

### 2. Delays and `$monitor` (NOR gate)

Follows a fixed schedule: inputs change at 15, 25 and 45 ns, and the run ends at 50 ns.

- Delays are relative: each `#n` is the gap since the previous event.
- `$monitor` prints whenever a watched signal changes.

### 3. Waveforms (4-bit maximum)

Drives `max4` and records every signal to a VCD file. The output changes at 0, 20, 30 and 55 ns.

- `$dumpvars(0, tb_name)` records the testbench and everything inside it.
- GTKWave shows buses in hex by default.

### 4. Self-checking tests (4-bit adder)

A `check` task drives the inputs, waits, compares the result and counts errors.

- Use `!==`, so that unknown (`x`) values are caught.
- The sum of two 4-bit numbers needs 5 bits.
- **Bug test:** changing `+` to `-` in the DUT makes 3 of the 4 tests fail. `0 + 0` still passes.

### 5. Sequential logic (decade counter)

Tests a 0 to 9 counter with synchronous reset and enable:

1. Reset gives 0.
2. The count runs from 0 to 9 and wraps.
3. With `en = 0`, the value holds.
4. Reset still works with `en = 0`.

- Inputs change on the falling edge, away from the rising edge where flip-flops sample.
- **Bug test:** moving the reset inside `if (en)` makes only the last check fail.

### 6. Reference models and `$random` (absolute difference)

Compares the DUT against a separately written model, using 6 corner cases and 200 random tests (206 in total).

- Write the model differently from the DUT, so they don't share a mistake.
- **Bug test:** `assign y = a - b;` gave 94 failures in 206 tests under Icarus Verilog.
- Some wrong answers hide: when `b - a` is exactly 128, `a - b` wraps to the correct value.

## Habits worth keeping

- Write down the expected behaviour before writing the testbench.
- Initialise the clock and the error counter.
- Check *when* things happen, not only the final result.
- End with a pass/fail summary and `$finish`.
- Break the DUT on purpose to prove the testbench can fail.

## Common problems

| Symptom | Likely cause |
|---|---|
| `Unknown module type` | The DUT file is missing from the `iverilog` command |
| Simulation never ends | No `$finish`, or the clock runs without one |
| Clock stays `x` | `clk` was never initialised |
| Old results after an edit | `iverilog` was not run again before `vvp` |
