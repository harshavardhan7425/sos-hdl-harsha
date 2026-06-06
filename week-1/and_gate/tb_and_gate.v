`timescale 1ns / 1ps

module tb_and_gate;

    // Inputs
    reg a;
    reg b;

    // Output
    wire y;

    // Instantiate the AND gate module
    and_gate uut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin

        // Test case 1
        a = 0; b = 0;
        #10;

        // Test case 2
        a = 0; b = 1;
        #10;

        // Test case 3
        a = 1; b = 0;
        #10;

        // Test case 4
        a = 1; b = 1;
        #10;

        $finish;
    end

endmodule