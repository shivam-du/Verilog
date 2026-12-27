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

## Source selection

- Use [mux2to1.v](mux2to1.v) for both hierarchical designs. [mux.v](mux.v) defines a gate-level variant with the same module name and a different interface. Compile it separately.
- Exclude `2to1mux.v` and `logicgates.v` from builds until their syntax errors are corrected. The AND gate and logic gate testbenches are empty templates.
- The supplied benches generate stimulus for manual inspection. Check the XDC pin assignments against your board before implementation.

[Shivam Chaurasiya](https://github.com/shivam-du)
