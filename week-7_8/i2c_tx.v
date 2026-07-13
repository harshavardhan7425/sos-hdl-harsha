module i2c_tx(
    CLK,
    reset,
    tx_start,
    tx_data,
    SCL,
    SDA,
    tx_done
);

input CLK;
input reset;
input tx_start;
input [7:0] tx_data;
output reg SCL;
inout SDA;
output reg tx_done;

localparam IDLE = 0;
localparam START = 1;
localparam TRANSFER = 2;
localparam ACK = 3;
localparam STOP = 4;
localparam COMPLETE = 5;

reg [3:0] current_state;
reg [3:0] bit_count;
reg [7:0] data;
reg sda_drive;
reg sda_out;
reg [3:0] clk_count;

assign SDA = (sda_drive) ? sda_out : 1'bz;

always @(posedge CLK or posedge reset) begin

    if(reset) begin
        current_state <= IDLE;
        SCL <= 1;
        sda_drive <= 1;
        sda_out <= 1;
        tx_done <= 0;
        bit_count <= 0;
        data <= 0;
        clk_count <= 0;
    end

    else if(current_state == IDLE) begin
        tx_done <= 0;
        SCL <= 1;
        sda_drive <= 1;
        sda_out <= 1;
        clk_count <= 0;
        if(tx_start) begin
            data <= tx_data;
            current_state <= START;
        end
        else begin
            current_state <= IDLE;
        end
    end

    else if(current_state == START) begin
        if(clk_count == 0) begin
            SCL <= 1;
            sda_drive <= 1;
            sda_out <= 1;
            clk_count <= clk_count + 1;
        end
        else if(clk_count == 1) begin
            sda_out <= 0;
            clk_count <= clk_count + 1;
        end
        else begin
            SCL <= 0;
            bit_count <= 0;
            clk_count <= 0;
            current_state <= TRANSFER;
        end
    end

    else if(current_state == TRANSFER) begin
        if(clk_count == 0) begin
            sda_drive <= 1;
            sda_out <= data[7];
            SCL <= 0;
            clk_count <= clk_count + 1;
        end
        else if(clk_count == 1) begin
            SCL <= 1;
            clk_count <= clk_count + 1;
        end
        else begin
            SCL <= 0;
            data <= data << 1;
            bit_count <= bit_count + 1;
            clk_count <= 0;
            if(bit_count == 7) begin
                current_state <= ACK;
            end
            else begin
                current_state <= TRANSFER;
            end
        end
    end

    else if(current_state == ACK) begin
        if(clk_count == 0) begin
            sda_drive <= 0;
            SCL <= 0;
            clk_count <= clk_count + 1;
        end
        else if(clk_count == 1) begin
            SCL <= 1;
            clk_count <= clk_count + 1;
        end
        else begin
            SCL <= 0;
            clk_count <= 0;
            current_state <= STOP;
        end
    end

    else if(current_state == STOP) begin
        if(clk_count == 0) begin
            sda_drive <= 1;
            sda_out <= 0;
            SCL <= 0;
            clk_count <= clk_count + 1;
        end
        else if(clk_count == 1) begin
            SCL <= 1;
            clk_count <= clk_count + 1;
        end
        else begin
            sda_out <= 1;
            clk_count <= 0;
            current_state <= COMPLETE;
        end
    end

    else if(current_state == COMPLETE) begin
        tx_done <= 1;
        sda_drive <= 1;
        sda_out <= 1;
        current_state <= IDLE;
    end

    else begin
        current_state <= IDLE;
    end

end

endmodule