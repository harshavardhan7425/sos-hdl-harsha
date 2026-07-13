`timescale 1ns/1ps

module tb_vending_mach_mealy;

reg reset;
reg coin5;
reg coin10;
reg clk;

wire dispense;
wire change;

vending_mach_mealy dut (
    .reset(reset),
    .coin5(coin5),
    .coin10(coin10),
    .clk(clk),
    .dispense(dispense),
    .change(change)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 1;
    coin5 = 0;
    coin10 = 0;

    #10;
    reset = 0;

    // Test 1 : 5 + 5 + 5
    @(posedge clk);
    coin5 = 1;

    @(posedge clk);
    coin5 = 0;

    @(posedge clk);
    coin5 = 1;

    @(posedge clk);
    coin5 = 0;

    @(posedge clk);
    coin5 = 1;

    @(posedge clk);
    coin5 = 0;

    #20;

    // Test 2 : 5 + 10
    @(posedge clk);
    coin5 = 1;

    @(posedge clk);
    coin5 = 0;

    @(posedge clk);
    coin10 = 1;

    @(posedge clk);
    coin10 = 0;

    #20;

    // Test 3 : 10 + 5
    @(posedge clk);
    coin10 = 1;

    @(posedge clk);
    coin10 = 0;

    @(posedge clk);
    coin5 = 1;

    @(posedge clk);
    coin5 = 0;

    #20;

    // Test 4 : 10 + 10
    @(posedge clk);
    coin10 = 1;

    @(posedge clk);
    coin10 = 0;

    @(posedge clk);
    coin10 = 1;

    @(posedge clk);
    coin10 = 0;

    #30;

    $stop;

end

endmodule