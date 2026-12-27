# Verilog digital design exercises

Small Verilog designs for practicing combinational logic, hierarchical multiplexers and synchronous counters. Run each example with its own source list to select the intended module definitions.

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
| [Half adder](half_adder.v) | [half_adder_tb](half_adder_tb.v) | Sum is XOR and carry is AND for all four inputs |
| [3-bit counter](counter.v) | [counter_tb](counter_tb.v) | Active-high synchronous reset and increment |
| [4-to-1 mux](mux4to1.v) | [mux4to1_tb](mux4to1_tb.v) | Three [2-to-1 cells](mux2to1.v) select one input |
| [8-to-1 mux](mux8to1.v) | [mux8to1_tb](mux8to1_tb.v) | Seven cells form three selection stages |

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

[Shivam Chaurasiya](https://github.com/shivam-du)
