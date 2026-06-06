module tb_bidirectional_counter;
    reg clk = 0;
    reg reset;
    reg enable;
    reg direction;
    wire [3:0] count;

    always #5 clk = ~clk;

    bidirectional_counter uut(.clk(clk), .reset(reset), .enable(enable), .direction(direction), .count(count));

    initial begin
        reset = 1'b1; enable = 1'b1; direction = 1'b1; #25;
        reset = 1'b0; #100;
        enable = 1'b0; #25;
        enable = 1'b1; #50;
        direction = 1'b0; #100;
        $finish;        
    end

endmodule