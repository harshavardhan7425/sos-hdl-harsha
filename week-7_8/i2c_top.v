module i2c_top(
    CLK,
    reset,
    tx_start,
    tx_data,
    tx_done,
    rx_data,
    rx_done
);

input CLK;
input reset;
input tx_start;
input [7:0] tx_data;
output tx_done;
output [7:0] rx_data;
output rx_done;

wire SCL;
wire SDA;

i2c_tx u_i2c_tx(
    .CLK(CLK),
    .reset(reset),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .SCL(SCL),
    .SDA(SDA),
    .tx_done(tx_done)
);

i2c_rx u_i2c_rx(
    .CLK(CLK),
    .reset(reset),
    .SCL(SCL),
    .SDA(SDA),
    .rx_data(rx_data),
    .rx_done(rx_done)
);

endmodule