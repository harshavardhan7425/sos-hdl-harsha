module spi_top(

    input clk,
    input reset,
    input start,
    input [7:0] tx_data,

    output [7:0] rx_data,
    output done

);

wire sclk;
wire mosi;
wire cs;
wire tx_done;

spi_tx master(
    .CLK(clk),
    .reset(reset),
    .tx_start(start),
    .tx_data(tx_data),
    .SCLK(sclk),
    .CS(cs),
    .tx_done(tx_done),
    .MOSI(mosi)
);

spi_rx slave(
    .reset(reset),
    .MOSI(mosi),
    .SCLK(sclk),
    .CS(cs),
    .rx_data(rx_data),
    .rx_done(done)
);

endmodule