`timescale 1ns/1ps

module tb_half_adder;
    reg a, b;
    wire sum, carry;
    half_adder uut (a, b, sum, carry);
    initial begin
        a = 1'b0;
        b = 1'b0;
        #10;

        a = 1'b1;
        b = 1'b0;
        #10;

        a = 1'b0;
        b = 1'b1;
        #10;

        a = 1'b1;
        b = 1'b1;
        #10;

        $stop;
    end
endmodule