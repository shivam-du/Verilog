`timescale 1ns/1ps
module andgate_tb;
    reg a, b;
    wire y;
    integer i;
    andgate dut(.a(a), .b(b), .y(y));
    initial begin
        for (i = 0; i < 4; i = i + 1) begin
            {a,b} = i[1:0];
            #1;
            if (y !== (a & b)) $fatal(1, "AND failed at %b%b", a, b);
        end
        $display("PASS: 4 AND combinations");
        $finish;
    end
endmodule
