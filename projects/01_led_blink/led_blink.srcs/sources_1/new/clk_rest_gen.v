`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/14 16:04:42
// Design Name: 
// Module Name: clk_rest_gen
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


module clk_rest_gen(
input wire rclk,
input wire clk,
input wire mmcnresetn,
input wire locked
input wire s0,
output wire rest,
    );
  clk_wiz_0 first
   (
    // Clock out ports
    .clk_out1(rclk),     // output clk_out1
    // Status and control signals
    .resetn(mmcnresetn), // input resetn
    .locked(locked),       // output locked
   // Clock in ports
    .clk_in1(clk)      // input clk_in1
     ); 
     assign rest = s0 && locked ;
     
endmodule
