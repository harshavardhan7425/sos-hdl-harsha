

module vending_mach_mealy(
    input reset,
    input coin5,
    input coin10,
    input clk,
    output reg dispense,
    output reg change
);

    localparam
        P0 = 2'b00,
        P5 = 2'b01,
        P10 = 2'b10;

    reg [1:0] current_state = P0;
    reg [1:0] next_state = P0;

    always @(posedge clk) begin
        if (reset)
            current_state <= P0;
        else
            current_state <= next_state;
    end

    always @(current_state or coin10 or coin5)  begin
        
        next_state = current_state;
        dispense = 0;
        change = 0;

        case (current_state)

            P0: begin
                if (coin5)
                    next_state = P5;
                else if (coin10)
                    next_state = P10;
            end

            P5: begin
                if (coin5)
                    next_state = P10;
                else if (coin10) begin
                    next_state = P0;
                    dispense = 1;
                end
            end

            P10: begin
                if (coin5) begin
                    next_state = P0;
                    dispense = 1;
                end
                else if (coin10) begin
                    next_state = P0;
                    dispense = 1;
                    change = 1;
                end
            end

            default: next_state = P0;

        endcase
    end

endmodule