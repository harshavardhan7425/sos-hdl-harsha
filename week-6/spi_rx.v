module spi_rx(

    input reset,
    input MOSI,
    input SCLK,
    input CS,

    output reg [7:0] rx_data,
    output reg rx_done

);

reg [2:0] bit_count;
reg [7:0] data;

always @(posedge SCLK or posedge reset) begin

    if (reset) begin

        bit_count <= 3'd0;
        data <= 8'd0;
        rx_data <= 8'd0;
        rx_done <= 1'b0;

    end

    else if (!CS) begin

        data[7-bit_count] <= MOSI;

        if(bit_count == 3'd7) begin

            rx_data <= {data[7:1], MOSI};
            rx_done <= 1'b1;
            bit_count <= 3'd0;

        end

        else begin

            bit_count <= bit_count + 1;
            rx_done <= 1'b0;

        end

    end

    else begin

        rx_done <= 1'b0;

    end

end

endmodule