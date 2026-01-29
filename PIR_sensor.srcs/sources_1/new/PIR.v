`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/18/2026 09:45:32 PM
// Design Name: 
// Module Name: PIR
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


module PIR(
input pir_signal ,
input rst,
input clk ,
output  detection ,
output reg seven_seg_AN0 ,
output reg [6:0] seg_num
    );
    reg sync0;
    reg sync1;
   always @(posedge clk or posedge rst ) begin 
   if (rst) begin 
   sync0 <= 0 ;
   sync1<= 0 ;
   end 
   else begin 
          sync0 <= pir_signal ;// 2 flipflops for meta stability 
          sync1 <= sync0 ;
     end
     end  
     assign detection = sync1;
     
   always @(*) begin 
   seven_seg_AN0 = 0 ;
   if (detection == 0 ) begin 
     seg_num = 7'b1000000;
     end 
    else 
      seg_num= 7'b1001111 ;
      end   
endmodule
