`timescale 1ns/1ps

module tb_full_adder;

    wire y, z;
    reg a, b, c;
    
    full_adder uut(
        a, b, c, y, z
    );

    initial begin
        a = 1'b0;
        b = 1'b0;
        c = 1'b0;
        #10;

        a = 1'b1;
        b = 1'b0;
        c = 1'b0;
        #10;

        a = 1'b0;
        b = 1'b1;
        c = 1'b0;
        #10;

        a = 1'b0;
        b = 1'b0;
        c = 1'b1;
        #10;

        a = 1'b1;
        b = 1'b1;
        c = 1'b0;
        #10;

        a = 1'b0;
        b = 1'b1;
        c = 1'b1;
        #10;

        a = 1'b1;
        b = 1'b0;
        c = 1'b1;
        #10;

        a = 1'b1;
        b = 1'b1;
        c = 1'b1;
        #10;

        $stop;
    end

endmodule;