`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Li JiaXing
// 
// Create Date: 2026/12/08 13:04:43
// Design Name: 
// Module Name: led_blink
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module led_blink(
input wire clk1,
input wire reset,
input wire[7:0] sw, 
output wire [8:1]led, 
output reg led_0 = 1'b0
reg fft1,
reg fft2,
wire end_reset
 );
clk_rest_gen second(
  .rest(reset)
);
clk_wiz_0 first
   (
    // Clock out ports
    .clk_out1(clk1),     // output clk_out1
    // Status and control signals
);
always @(posedge clk1) begin 
 if (reset == 0)begin 
    fft1 <=1'b0;
    fft2 <=1'b0;
    end_reset <=1'b0;
    end
 else begin
    assign fft1 <= reset;
    assign fft2 <= fft1;
    assign end_reset <= fft2;
    end
end;
reg [24:0] cout = 25'd0;
 if (end_reset)begin
  always @(posedge clk)begin
  if (cout == 25'd24999999) begin
      cout <=25'd0;
      led_0 <=~led_0;
   end
   else begin
      cout <=cout + 25'd1;
   end 
  end
 assign led = sw;
 end
 else begin
 cout  <= 25'd0;
 led_0 <=1'd0;
 led [8:1] =8'b00000000;
 end
 endmodule

