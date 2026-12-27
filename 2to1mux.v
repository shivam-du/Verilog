`timescale 1ns/1ps
module mux2to1_scalar(input wire IN1, IN2, sel, output wire out);
    assign out = sel ? IN2 : IN1;
endmodule
