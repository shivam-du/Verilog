`timescale 1ns/1ps
// Top-level port names match andconstraint.xdc.
module andconstraint(input wire a, b, output wire y);
    andgate gate_inst(.a(a), .b(b), .y(y));
endmodule
