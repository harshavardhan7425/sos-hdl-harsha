`timescale 1ns/1ps

module tb_mux2_en;

    reg a;
    reg b;
    reg sel;
    reg en;
    wire y;

    mux2_en uut (
        .a(a),
        .b(b),
        .sel(sel),
        .en(en),
        .y(y)
    );

    initial begin
        a = 0; b = 0; sel = 0; en = 0; #10;
        a = 0; b = 1; sel = 0; en = 1; #10;
        a = 0; b = 1; sel = 1; en = 1; #10;
        a = 1; b = 0; sel = 0; en = 1; #10;
        a = 1; b = 0; sel = 1; en = 1; #10;
        a = 1; b = 1; sel = 0; en = 0; #10;
        a = 1; b = 1; sel = 1; en = 1; #10;
        $stop;
    end

endmodule