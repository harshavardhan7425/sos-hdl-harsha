module tb_traffic_light;

reg clk = 0;
reg reset;

wire red;
wire yellow;
wire green;

traffic_light uut(
    .clk(clk),
    .reset(reset),
    .red(red),
    .yellow(yellow),
    .green(green)
);

always #5 clk = ~clk;

initial
begin
    reset = 1'b1;

    repeat(2)
        @(posedge clk);

    reset = 1'b0;

    repeat(20)
        @(posedge clk);

    $finish;
end

endmodule