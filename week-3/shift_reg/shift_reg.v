module shift_reg(
    input clk,
    input data, // assuming 1 bit per 1 clock cycle
    input reset,
    output reg [3:0] register = 4'b0000
);

always @(posedge(clk)) begin
    if (~reset) begin
        register[3] <= data;
        register[2] <= register[3];
        register[1] <= register[2];
        register[0] <= register[1];
    end
    else register = 4'b0000;
end



endmodule