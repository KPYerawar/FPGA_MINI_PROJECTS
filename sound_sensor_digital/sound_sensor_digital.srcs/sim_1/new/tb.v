`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/21/2026 01:57:18 PM
// Design Name: 
// Module Name: tb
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


module tb;
reg d_in ;
wire  dout;
reg  clk;
reg  rst;
wire  [15:0] led ;


sound_dig d1 (
.d_in(d_in),
.dout(dout),
.clk(clk),
.led(led),
.rst(rst));

always #10 clk = ~clk ;

initial begin 
rst =  1 ;
clk = 0 ;
#300 ;
rst  = 0 ;


repeat (10 ) begin 

d_in = $random %2 ;
#20 ;
end 
end
endmodule
