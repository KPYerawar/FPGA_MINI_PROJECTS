`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/20/2026 09:11:32 AM
// Design Name: 
// Module Name: soundsensor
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


module soundsensor(
input clk,
input vauxp6 , vauxn6 ,
input vp_in , vn_in ,
output [15:0] led 

    );
    reg [11:0] sound_level;
    
    wire [15:0] do_out ;
    wire eoc_out ;
    wire drdy_out;
    
    xadc_wiz_0 your_instance_name (
  .di_in(16'h0),                              // input wire [15 : 0] di_in
  .daddr_in(7'h16),                        // input wire [6 : 0] daddr_in
  .den_in(eoc_out),                            // input wire den_in
  .dwe_in(1'b0),                            // input wire dwe_in
  .drdy_out(drdy_out),                        // output wire drdy_out
  .do_out(do_out),                            // output wire [15 : 0] do_out
  .dclk_in(clk),                          // input wire dclk_in
  .reset_in(1'b0),                        // input wire reset_in
  .vp_in(1'b0),                              // input wire vp_in
  .vn_in(1'b0),                              // input wire vn_in
  .vauxp6(vauxp6),                            // input wire vauxp6
  .vauxn6(vauxn6),                            // input wire vauxn6
  .user_temp_alarm_out(),  // output wire user_temp_alarm_out
  .vccint_alarm_out(),        // output wire vccint_alarm_out
  .vccaux_alarm_out(),        // output wire vccaux_alarm_out
  .ot_out(),                            // output wire ot_out
  .channel_out(),                  // output wire [4 : 0] channel_out
  .eoc_out(eoc_out),                          // output wire eoc_out
  .alarm_out(),                      // output wire alarm_out
  .eos_out(eos_out),                          // output wire eos_out
  .busy_out()                        // output wire busy_out
);

always @(posedge clk) begin 
    if (drdy_out)
    sound_level <= do_out[15:4];
    end 
    assign led = {sound_level,4'b0};
endmodule
