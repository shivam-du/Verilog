# Verilog digital design exercises

![Language:Verilog](https://img.shields.io/badge/Language-Verilog-125C83) ![Simulation:Icarus Verilog](https://img.shields.io/badge/Simulation-Icarus%20Verilog-08776B) ![FPGA:Vivado](https://img.shields.io/badge/FPGA-Vivado-63499E)

Small Verilog designs for practicing combinational logic, hierarchical multiplexers and synchronous counters. Run each example with its own source list to select the intended module definitions.

[How the multiplexer scales](#how-the-multiplexer-scales) · [Simulate a design](#simulate-a-design) · [Example index](#example-index) · [Expected behavior](#expected-behavior) · [Compilation and self-checks](#compilation-and-self-checks) · [Verification notes](#verification-notes)

## How the multiplexer scales

The 8-to-1 multiplexer uses seven copies of one two-input cell. The low select bit chooses a member of each pair, the middle bit chooses a pair within each half, and the high bit chooses the output half.

```mermaid
flowchart LR
    A["in 0–1"] --> M0["MUX 0"]
    B["in 2–3"] --> M1["MUX 1"]
    C["in 4–5"] --> M2["MUX 2"]
    D["in 6–7"] --> M3["MUX 3"]
    M0 --> M4["MUX 4"]
    M1 --> M4
    M2 --> M5["MUX 5"]
    M3 --> M5
    M4 --> M6["MUX 6"]
    M5 --> M6
    M6 --> Y["out"]
```

With select **101**, the first stage chooses the odd-numbered bits. The middle stage keeps bits 1 and 5. The final stage selects bit 5.

## Simulate a design

From the repository root, compile the 8-to-1 multiplexer and run its testbench with Icarus Verilog.

```sh
iverilog -g2012 -s mux8to1_tb -o mux8.vvp mux2to1.v mux8to1.v mux8to1_tb.v
vvp mux8.vvp
```

The bench applies two input patterns and sweeps all eight select values. To see the output in Vivado, use **mux8to1_tb** as simulation top and add the input bus, select and output to the waveform. The expected output is `in[sel]`.

## Example index

| Design | Bench | What to check |
| --- | --- | --- |
| [AND gate](andgate.v) | [andgate_tb](andgate_tb.v) | All four input pairs, self-checking |
| [Logic gates](logicgates.v) | [tb_logicgates](tb_logicgates.v) | AND, OR, NOT A and XOR checked together |
| [Half adder](half_adder.v) | [half_adder_tb](half_adder_tb.v) | Sum is XOR and carry is AND for all four inputs |
| [3-bit counter](counter.v) | [counter_tb](counter_tb.v) | Active-high synchronous reset and increment |
| [4-to-1 mux](mux4to1.v) | [mux4to1_tb](mux4to1_tb.v) | Three [2-to-1 cells](mux2to1.v) select one input |
| [8-to-1 mux](mux8to1.v) | [mux8to1_tb](mux8to1_tb.v) | Seven cells form three selection stages |

## Expected behavior

| A | B | AND / carry | OR | NOT A | XOR / sum |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 0 | 0 |

The half adder reuses two columns of this table. Its concatenated carry and sum form the two-bit binary value of A + B. The counter introduces state. A high reset clears it on the next rising edge, and with reset low it increments modulo eight.

## Compilation and self-checks

Compile the complete source set, then select one simulation top at a time. Each test below checks all four input pairs and stops on a mismatch.

```sh
iverilog -g2012 -Wall -tnull *.v
iverilog -g2012 -s andgate_tb -o and.vvp *.v
vvp and.vvp
iverilog -g2012 -s tb_logicgates -o gates.vvp *.v
vvp gates.vvp
```

The hierarchical multiplexers use [mux2to1](mux2to1.v). The scalar alternatives are [mux2to1_gate](mux.v) and [mux2to1_scalar](2to1mux.v). Use named ports when switching between their interfaces.

For board projects, use [andconstraint](andconstraint.v) with [andgate.v](andgate.v) and the AND constraints, or mux2to1_gate with the mux constraints. Check the pin assignments against your board.

## Verification notes

Icarus Verilog compiled the full source set. The AND and combined gate benches passed their truth-table checks. The counter, half-adder and hierarchical mux benches provide stimulus for manual waveform inspection. A separate local regression checked 2,048 input and select combinations against the multiplexer outputs and AND wrapper. That supplemental harness is outside this repository.

| Board example | Top module | Constraint file |
| --- | --- | --- |
| Switches to LED | andconstraint | [AND pin assignments](andconstraint.xdc) |
| Two data switches and select | mux2to1_gate | [MUX pin assignments](muxconstraint.xdc) |

[Shivam Chaurasiya](https://github.com/shivam-du)
