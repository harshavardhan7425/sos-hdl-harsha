`timescale 1ns/1ps

module tb_spi;

reg clk;
reg reset;
reg start;
reg [7:0] tx_data;

wire [7:0] rx_data;
wire done;

spi_top uut(

    .clk(clk),
    .reset(reset),
    .start(start),
    .tx_data(tx_data),
    .rx_data(rx_data),
    .done(done)

);

always #5 clk = ~clk;

task send_data;

input [7:0] data;

begin

    tx_data = data;

    #10;
    start = 1'b1;

    #10;
    start = 1'b0;

    wait(done);

    #20;

    if(rx_data == tx_data)
        $display("RESULT       = PASS");
    else
        $display("RESULT       = FAIL");


    #40;

end

endtask

initial begin

    clk = 1'b0;
    reset = 1'b1;
    start = 1'b0;
    tx_data = 8'd0;

    #30;
    reset = 1'b0;

    #20;

    send_data(8'b10101010);

    send_data(8'b11001100);

    send_data(8'b11110000);

    #100;



    $stop;

end

endmodule