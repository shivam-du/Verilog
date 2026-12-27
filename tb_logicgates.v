`timescale 1ns/1ps
module tb_logicgates;
    reg a, b;
    wire and_y, or_y, not_y, xor_y;
    integer i;
    logicgates dut(a, b, and_y, or_y, not_y, xor_y);
    initial begin
        for (i = 0; i < 4; i = i + 1) begin
            {a,b} = i[1:0];
            #1;
            if ({and_y,or_y,not_y,xor_y} !== {a & b,a | b,~a,a ^ b})
                $fatal(1, "Logic mismatch at %b%b", a, b);
        end
        $display("PASS: 4 truth-table rows");
        $finish;
    end
endmodule
