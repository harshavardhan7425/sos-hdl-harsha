`timescale 1ns/1ps

module tb_i2c;

reg CLK;
reg reset;
reg tx_start;
reg [7:0] tx_data;
wire tx_done;
wire [7:0] rx_data;
wire rx_done;

reg [7:0] test_data [0:5];
integer i;
integer pass_count;
integer fail_count;

i2c_top u_i2c_top(
    .CLK(CLK),
    .reset(reset),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx_done(tx_done),
    .rx_data(rx_data),
    .rx_done(rx_done)
);

initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end

initial begin
    test_data[0] = 8'b10101010;
    test_data[1] = 8'b11001100;
    test_data[2] = 8'b11110000;
    test_data[3] = 8'b00001111;
    test_data[4] = 8'b11111111;
    test_data[5] = 8'b00000000;

    reset = 1;
    tx_start = 0;
    tx_data = 0;
    pass_count = 0;
    fail_count = 0;

    #20;
    reset = 0;
    #20;

    for(i = 0; i < 6; i = i + 1) begin
        tx_data = test_data[i];
        tx_start = 1;
        #10;
        tx_start = 0;

        wait(tx_done == 1);
        wait(rx_done == 1);
        #20;

        $display("--------------------------------");
        $display("Transmitted = %b", test_data[i]);
        $display("Received    = %b", rx_data);
        if(rx_data == test_data[i]) begin
            $display("PASS");
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL");
            fail_count = fail_count + 1;
        end
        $display("--------------------------------");

        #40;
    end

    $display("Total PASS = %d", pass_count);
    $display("Total FAIL = %d", fail_count);

    $finish;
end

endmodule