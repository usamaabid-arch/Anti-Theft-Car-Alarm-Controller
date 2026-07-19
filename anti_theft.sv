`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/13/2026 03:17:54 AM
// Design Name: 
// Module Name: anti_theft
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


module anti_theft(
input logic clk, rst,
input logic ignit, hidden_sw, bre_badd,
input logic driv_door, pasngr_door,

output logic led, f_pump, alrm
);

typedef enum logic [1:0] {armd, trigg, sound, disarmd} state;

state current_state, nextstate;

integer cnt=0;
integer led_cnt;

parameter T_ARM_DELAY       = 2;
parameter T_DRIVER_DELAY = 3;
parameter T_PASSENGER_DELAY = 2;
parameter T_ALARM_ON = 2;
parameter LED_PERIOD        = 5;


//     STATE REG

always_ff @(posedge clk or posedge rst) begin
    if (rst)
        current_state <= armd;   // reset state cond.
    else
        current_state <= nextstate;
end

// counter

always_ff @(posedge clk or posedge rst) begin

    if(rst)
    cnt <= 0;

    else if(current_state == trigg || current_state == sound)
    cnt <= cnt + 1;

    else
    cnt <= 0;
    
    

end


// blink

always_ff @(posedge clk or posedge rst) begin

    if(rst)
        led_cnt <= 0;

    else
        led_cnt <= led_cnt + 1;

end


// NEXT STATE

always_comb begin

    led = 0;
    f_pump = 0;
    alrm = 0;
    nextstate = current_state;

case(current_state)

armd: begin
    if(driv_door)
    nextstate = trigg;
    if(led_cnt % LED_PERIOD < LED_PERIOD/2)
    led = 1;
    else
    led = 0;

end

trigg: begin

    led = 1;

    if(ignit) begin

        if(hidden_sw && bre_badd)
            f_pump = 1;

        nextstate = disarmd;
    end

    else begin

        if(pasngr_door) begin
            if(cnt >= T_PASSENGER_DELAY)
                nextstate = sound;
        end
        else begin
            if(cnt >= T_DRIVER_DELAY)
                nextstate = sound;
        end

    end

end

sound: begin

    led = 1;
    alrm = 1;

  //  if(cnt >= T_ALARM_ON)
     //   nextstate = armd;

    if(ignit) begin

        if(hidden_sw && bre_badd)
            f_pump = 1;

        nextstate = disarmd;
    end

end

disarmd: begin

    led = 0;

    if(!ignit)
        nextstate = armd;

end
endcase


end
endmodule