`timescale 1ns/1ps
`default_nettype wire

module tb_uart_tx;

reg clk;
reg reset;
reg tx_start;
reg [7:0] data_in;
reg baud_tick;

wire tx;
wire busy;
wire done;

uart_tx dut(
    .clk(clk),
    .reset(reset),
    .tx_start(tx_start),
    .data_in(data_in),
    .baud_tick(baud_tick),
    .tx(tx),
    .busy(busy),
    .done(done)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


initial begin
    baud_tick = 0;

    forever begin
        #100;
        baud_tick = 1;

        #10;
        baud_tick = 0;
    end
end


initial begin

    reset = 1;
    tx_start = 0;
    data_in = 0;

    #30;
    reset = 0;

    #50;

    data_in = 8'b10101011;

    tx_start = 1;
    #10;
    tx_start = 0;

    wait(done);

    #300;

    $finish;

end

endmodule