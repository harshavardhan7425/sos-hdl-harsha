module i2c_rx(
    CLK,
    reset,
    SCL,
    SDA,
    rx_data,
    rx_done
);

input CLK;
input reset;
input SCL;
inout SDA;
output reg [7:0] rx_data;
output reg rx_done;

localparam IDLE = 0;
localparam RECEIVE = 1;
localparam ACK = 2;
localparam COMPLETE = 3;

reg [3:0] current_state;
reg [3:0] bit_count;
reg [7:0] data;
reg sda_drive;
reg sda_out;
reg scl_prev;
reg sda_prev;
reg sda_curr;

assign SDA = (sda_drive) ? sda_out : 1'bz;

always @(posedge CLK or posedge reset) begin

    if(reset) begin
        current_state <= IDLE;
        bit_count <= 0;
        data <= 0;
        rx_data <= 0;
        rx_done <= 0;
        sda_drive <= 0;
        sda_out <= 1;
        scl_prev <= 1;
        sda_prev <= 1;
        sda_curr <= 1;
    end

    else if(current_state == IDLE) begin
        rx_done <= 0;
        sda_drive <= 0;
        if(scl_prev == 1 && SCL == 1 && sda_prev == 1 && SDA == 0) begin
            current_state <= RECEIVE;
            bit_count <= 0;
        end
        else begin
            current_state <= IDLE;
        end
        scl_prev <= SCL;
        sda_prev <= SDA;
    end

    else if(current_state == RECEIVE) begin
        sda_drive <= 0;
        if(scl_prev == 0 && SCL == 1) begin
            data <= {data[6:0], SDA};
            bit_count <= bit_count + 1;
            if(bit_count == 7) begin
                current_state <= ACK;
            end
            else begin
                current_state <= RECEIVE;
            end
        end
        else begin
            current_state <= RECEIVE;
        end
        scl_prev <= SCL;
        sda_prev <= SDA;
    end

    else if(current_state == ACK) begin
        if(scl_prev == 1 && SCL == 0) begin
            sda_drive <= 1;
            sda_out <= 0;
            current_state <= ACK;
        end
        else if(scl_prev == 0 && SCL == 1) begin
            rx_data <= data;
            rx_done <= 1;
            current_state <= COMPLETE;
        end
        else begin
            current_state <= ACK;
        end
        scl_prev <= SCL;
        sda_prev <= SDA;
    end

    else if(current_state == COMPLETE) begin
        sda_drive <= 0;
        if(scl_prev == 1 && SCL == 0) begin
            current_state <= IDLE;
        end
        else begin
            current_state <= COMPLETE;
        end
        scl_prev <= SCL;
        sda_prev <= SDA;
    end

    else begin
        current_state <= IDLE;
    end

end

endmodule