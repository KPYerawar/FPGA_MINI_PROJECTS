`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/18/2026 10:29:48 PM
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

reg clk ;
reg pir_signal;
reg rst ;
wire detection ;
wire seven_seg_AN0;
wire [6:0]seg_num ;


PIR p1 ( 
.clk (clk) ,
.pir_signal (pir_signal) ,
.rst ( rst) ,
.seven_seg_AN0(seven_seg_AN0),
.seg_num(seg_num),
.detection (detection ) 
);

always #50 clk = ~clk ;


initial begin 
clk = 0 ;
rst = 1 ;
pir_signal = 0 ;
#100 ;
rst = 0 ;

repeat (10 ) begin 
pir_signal = $random % 2;
#80;
end 
end  
endmodule
