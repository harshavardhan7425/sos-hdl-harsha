`default_nettype wire

module uart_tx(
    input clk,
    input reset,
    input tx_start,
    input [7:0] data_in,
    input baud_tick,

    output reg tx,
    output reg busy,
    output reg done
);

localparam  IDLE    = 2'b00,
            WRITE   = 2'b01,
            PARITY  = 2'b10;

reg [1:0] current_state = IDLE;

reg [7:0] shift_reg;
reg [3:0] bit_number;
reg parity_sent;

integer one_count;

always @(posedge clk) begin

    if(reset) begin
        current_state <= IDLE;
        tx <= 1'b1;
        busy <= 1'b0;
        done <= 1'b0;
        shift_reg <= 0;
        bit_number <= 0;
        parity_sent <= 0;
        one_count <= 0;
    end
    else begin
        done <= 1'b0;
        case(current_state)

        IDLE: begin
            tx <= 1'b1;
            busy <= 1'b0;
            if(tx_start) begin
                shift_reg <= data_in;
                bit_number <= 0;
                parity_sent <= 0;
                one_count <= 0;
                busy <= 1'b1;
                current_state <= WRITE;
            end
        end

        WRITE: begin
            if(baud_tick) begin
                if(bit_number == 0) begin
                    tx <= 1'b0;
                    bit_number <= 1;
                end
                else if(bit_number <= 8) begin
                    tx <= shift_reg[bit_number-1];
                    if(shift_reg[bit_number-1])
                        one_count <= one_count + 1;
                    bit_number <= bit_number + 1;
                end
                else begin
                    current_state <= PARITY;
                end
            end
        end

        PARITY: begin
            if(baud_tick) begin

                if(!parity_sent) begin
                    tx <= one_count[0];
                    parity_sent <= 1'b1;
                end
                else begin
                    tx <= 1'b1;
                    busy <= 1'b0;
                    done <= 1'b1;
                    current_state <= IDLE;
                end
            end
        end

        endcase
    end
end
endmodule