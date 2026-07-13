// 8 data bits
// even parity
// assuming baud tick beats slower than clock. Atleast 2 times slower

`default_nettype wire

module uart_rx (
    input rx,
    input reset,
    input clk,
    input baud_tick,

    output reg[7:0] data,
    output reg error
);

    reg[7:0] data_out = 8'd0;

    localparam
        IDLE    = 3'b000,
        START   = 3'b001,
        RECEIVE = 3'b010,
        PARITY  = 3'b011,
        ASSERT  = 3'b101,
        ERROR   = 3'b110,
        START_2 = 3'b111;

    reg[2:0] current_state = IDLE;
    reg[2:0] next_state = IDLE;

    reg[3:0] count = 4'd0;
    reg[3:0] one_count = 4'd0;



    always @(posedge clk)
    begin

        if(reset)
        begin
            current_state <= IDLE;

            data_out <= 8'd0;
            data <= 8'd0;

            count <= 4'd0;
            one_count <= 4'd0;

            error <= 1'b0;
        end


        else if(current_state == RECEIVE && count >= 4'd8)
        begin
            current_state <= PARITY;

            count <= 4'd0;

            error <= 1'b0;
        end


        else if(current_state == ASSERT)
        begin
            data <= data_out;

            current_state <= IDLE;

            data_out <= 8'd0;

            count <= 4'd0;
            one_count <= 4'd0;

            error <= 1'b0;
        end


        else if(current_state == ERROR)
        begin
            error <= 1'b1;

            current_state <= IDLE;

            count <= 4'd0;
            one_count <= 4'd0;
        end


        else if(current_state == IDLE)
        begin
            one_count <= 4'd0;

            error <= 1'b0;

            current_state <= next_state;
        end


        else if(current_state == RECEIVE)
        begin

            if(baud_tick)
            begin

                data_out[count] <= rx;

                if(rx)
                    one_count <= one_count + 4'd1;

                count <= count + 4'd1;

            end

            current_state <= next_state;

            error <= 1'b0;

        end


        else
        begin
            current_state <= next_state;

            error <= 1'b0;
        end

    end



    always @(*)
    begin

        next_state = current_state;

        case(current_state)

        IDLE:
        begin

            if(rx == 1'b0 && baud_tick)
                next_state = START_2;

            else if(rx == 1'b0)
                next_state = START;

        end



        START:
        begin

            if(rx == 1'b0 && baud_tick)
                next_state = RECEIVE;

        end



        START_2:
        begin

            if(rx == 1'b0)
                next_state = RECEIVE;

        end



        PARITY:
        begin

            if(baud_tick)
            begin

                if(rx == one_count[0])
                    next_state = ASSERT;

                else
                    next_state = ERROR;

            end

        end



        ERROR:
        begin
            next_state = ERROR;
        end



        default:
        begin
            next_state = current_state;
        end

        endcase

    end

endmodule