/* Red stays for 3 clock cycles then Red+Yellow stays for 1 clock cycle
then again green stays for 3 clock cycles and finally yellow for
1 clock cycle and again the loop repeats*/

module traffic_light(
    input reset,
    input clk,
    output reg red,
    output reg yellow,
    output reg green
);

localparam S_RED = 2'b00, S_RED_YELLOW = 2'b01, S_GREEN = 2'b10, S_YELLOW = 2'b11;
reg [1:0] current_state = S_RED;
reg [1:0] next_state;
integer timer = 0;

integer red_timer = 3;
integer red_yellow_timer = 1;
integer green_timer = 3;
integer yellow_timer = 1;

always @(posedge(clk)) begin
    if (reset) begin
        current_state <= S_RED;
        timer <= 0;
    end
    else begin
        current_state <= next_state;
        if (current_state != next_state)
            timer <= 0;
        else   
            timer <= timer + 1;
    end 
end

always @(current_state, timer) begin
    next_state = current_state;
    red = 0;
    green = 0;
    yellow = 0;
    case (current_state)
    
    S_RED: begin
        red = 1'b1;
        if (timer == red_timer - 1)
            next_state = S_RED_YELLOW;
    end
    
    S_RED_YELLOW: begin
        red = 1'b1;
        yellow = 1'b1;
        if (timer == red_yellow_timer - 1)
            next_state = S_GREEN;
    end

    S_GREEN: begin
        green = 1'b1;
        if (timer == green_timer - 1)
            next_state = S_YELLOW;
    end

    S_YELLOW: begin
        yellow = 1'b1;
        if (timer == yellow_timer - 1)
            next_state = S_RED;
    end

    endcase
end

endmodule