module spi_tx(
   input CLK,
   input reset,
   input tx_start,
   input [7:0] tx_data,
   output reg SCLK,
   output reg CS,
   output reg tx_done,
   output reg MOSI
);

localparam
   IDLE = 2'b00,
   LOAD = 2'b01,
   SHIFT = 2'b10,
   COMPLETE = 2'b11;

reg [1:0] current_state = IDLE;
reg [2:0] bit_count;
reg [7:0] data;

always @(posedge CLK) begin
   if (reset) begin
      current_state <= IDLE;
      CS <= 1'b1;
      MOSI <= 1'b0;
      bit_count <= 3'd0;
      data <= 8'd0;
      SCLK <= 1'b0;
      tx_done <= 1'b0;
   end

   else if (current_state == IDLE) begin
      tx_done <= 1'b0;
      SCLK <= 1'b0;

      if (tx_start)
         current_state <= LOAD;
   end

   else if (current_state == LOAD) begin
      CS <= 1'b0;
      bit_count <= 3'd0;
      data <= tx_data;
      MOSI <= tx_data[7];
      current_state <= SHIFT;
   end

   else if (current_state == SHIFT) begin

      SCLK <= ~SCLK;

      if (!SCLK) begin

         MOSI <= data[7-bit_count];

         if (bit_count == 3'd7) begin
            current_state <= COMPLETE;
            bit_count <= 3'd0;
         end
         else
            bit_count <= bit_count + 1;

      end

   end

   else begin
      tx_done <= 1'b1;
      current_state <= IDLE;
      CS <= 1'b1;
      SCLK <= 1'b0;
      MOSI <= 1'b0;
      bit_count <= 3'd0;
   end

end

endmodule