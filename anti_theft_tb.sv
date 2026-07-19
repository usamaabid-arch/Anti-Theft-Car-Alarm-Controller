`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/13/2026 03:18:25 AM
// Design Name: 
// Module Name: anti_theft_tb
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


module anti_theft_tb();

logic clk, rst,ignit, hidden_sw, bre_badd, driv_door, pasngr_door;
 logic led, f_pump, alrm;
 
 anti_theft dut (
  .clk(clk), .rst(rst),.ignit(ignit), .hidden_sw(hidden_sw), .bre_badd(bre_badd), 
  .driv_door(driv_door), .pasngr_door(pasngr_door), 
 .led(led), .f_pump(f_pump), .alrm(alrm) 
     );
initial clk = 0;
always #5 clk=~clk;

initial begin
 rst=1; ignit=0; hidden_sw=0; bre_badd=0; driv_door=0; pasngr_door=0; #10;
 rst=0; ignit=1; hidden_sw=0; bre_badd=0; driv_door=0; pasngr_door=0; #10;
ignit=1; hidden_sw=1; bre_badd=1; driv_door=0; pasngr_door=0; #10;
ignit=0; hidden_sw=0; bre_badd=1; driv_door=1; pasngr_door=1; #10;
ignit=1; hidden_sw=1; bre_badd=1; driv_door=1; pasngr_door=1; #10;
ignit=1; hidden_sw=1; bre_badd=1; driv_door=0; pasngr_door=0; #10;
ignit=1;   #10;
ignit=0;  #20;

rst=0; ignit=0; hidden_sw=0; bre_badd=0; driv_door=0; pasngr_door=0;
#10 rst=1;

#10 driv_door=1;
#10 ignit=1;
#10 hidden_sw=1; bre_badd=1;
#10 driv_door=0;
#10 ignit=0;
clk = 0;
rst = 1;
ignit = 0;
hidden_sw = 0;
bre_badd = 0;
driv_door = 0;

#10 rst = 0;

// ---- Door opened ----
#10 driv_door = 1;
// ---- Ignition still OFF ? should go to SOUND ----
#20 ignit = 0;

// ---- Alarm should be ON ----
#50;

// ---- Correct start sequence ----
ignit = 1;
hidden_sw = 1;
bre_badd = 1;

#20;

// ---- Stop ignition ----
ignit = 0;
driv_door = 0;

#20;


#20 $finish;

end

initial begin
$monitor("Time=%0t | clk=%b | reset=%b | ignit=%b | hidden_sw=%b |  bre_badd= %b  | driv_door=%b | pasngr_door=%b | led=%b | f_pump=%b |  alrm= %b  | state=%0d",
$time, clk,rst, ignit, hidden_sw, bre_badd, driv_door, pasngr_door, led, f_pump, alrm,  dut.current_state);
end
endmodule
