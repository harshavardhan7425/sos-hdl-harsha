module bidirectional_counter(
    input clk,
    input reset,
    input enable,
    input direction, // 1 for Forward and 0 for Backward
    output [3:0] count
);

reg [3:0] count_int;

always @(posedge clk)
begin
    if (reset == 1'b1)
        count_int <= 4'b0000;

    else if (enable == 1'b1)
    begin
        if (direction == 1'b1)
            count_int <= count_int + 1;

        else
            count_int <= count_int - 1;
    end
end

assign count = count_int;

endmodule