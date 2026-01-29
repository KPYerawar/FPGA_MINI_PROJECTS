`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/21/2026 01:48:58 PM
// Design Name: 
// Module Name: sound_dig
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


module sound_dig(

input d_in ,
output dout,
input clk,
input rst  ,
output [15:0] led   );


reg stable0 ;
reg stable1;

always @(posedge clk or posedge rst ) begin
if (rst  ) begin 
stable0 <= 1'b0 ;
stable1 <= 1'b0 ;
end 

else  begin 
stable0 <= d_in ;
stable1 <= stable0 ;
end 
 end 
assign dout = stable1;
assign led = {16{stable1}};

 
 
endmodule
