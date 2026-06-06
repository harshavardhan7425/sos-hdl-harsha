module tb_shift_reg;
    reg clk = 0;
    reg reset;
    reg data = 0;
    wire [3:0] register;

    shift_reg uut(.clk(clk), .reset(reset), .data(data), .register(register));

    always #5 clk = ~clk;

    initial begin
        reset = 1'b1; #25;
        reset = 1'b0;
        data = 1'b0; @(posedge clk);
        data = 1'b1; @(posedge clk);
        data = 1'b0; @(posedge clk);
        data = 1'b1; @(posedge clk);
        data = 1'b1; @(posedge clk);
        data = 1'b0; @(posedge clk);
        data = 1'b0; @(posedge clk);
        data = 1'b1; @(posedge clk);
        data = 1'b1; @(posedge clk);
        data = 1'b1; @(posedge clk);
        data = 1'b0; @(posedge clk);
        data = 1'b1; @(posedge clk);
        data = 1'b0; @(posedge clk); 
        data = 1'b1; @(posedge clk);
        data = 1'b0; @(posedge clk); 
        data = 1'b1; @(posedge clk);
        data = 1'b0; @(posedge clk); 
        $finish;        
    end
endmodule