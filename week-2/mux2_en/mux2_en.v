module mux2_en(
    input a,
    input b,
    input sel,
    input en,
    output reg y
);

always @(*) begin
    if (en == 1'b0)
        y = 1'b0;
    else if (sel == 1'b0)
        y = a;
    else y = b;
end

endmodule