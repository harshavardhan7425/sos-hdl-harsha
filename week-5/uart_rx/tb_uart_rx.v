`timescale 1ns/1ps

module tb_uart_rx;

    reg clk = 1'b0;
    reg baud_tick = 1'b0;
    reg rx = 1'b1;
    wire[7:0] data;
    reg reset = 1'b0;
    wire error;

    uart_rx uut(.clk(clk), .baud_tick(baud_tick), .rx(rx), .data(data), .reset(reset), .error(error));

    initial begin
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
        #30;

        reset = 0;

        #40;

        rx = 0;          // start

        #110 rx = 1;
        #110 rx = 0;
        #110 rx = 1;
        #110 rx = 1;
        #110 rx = 0;
        #110 rx = 1;
        #110 rx = 0;
        #110 rx = 1;

        #110 rx = 1;     // parity

        #500;

        $stop;

    end


endmodule