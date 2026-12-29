`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:  Anonymous
// Engineer: DoKA (Tsuyoshi Kadokura)
// 
// Create Date: 2026/12/30 07:10:36
// Design Name: Green and Red LED Blinking on EBAZ4205
// Module Name: l_chika
// Project Name: l_chika
// Target Devices: xc7z010clg400-1 on EBAZ4205-Arcade Board
// Tool Versions: Vivado 2022.2
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module l_chika(
    input clock_50,     // Input  port N18
    input I_RESET,      // Input  port A20
    output greenLED,    // Output port W13
    output redLED       // Output port W14
    );
    wire clk1Hz;
    reg [2:0] pattern;
    
    clkdiv clkdiv1(.ck(clock_50), .max(26'd25000000), .tc(clk1Hz));
    
    always @(posedge clk1Hz)begin
        if (!I_RESET) begin
            pattern <= 3'b000;
        end
        else begin
            pattern <= pattern + 1'b1;
        end
    end
    assign greenLED = pattern[0];
    assign redLED   = pattern[1];
endmodule

module clkdiv(
    input ck,
    input [25:0] max,
    output tc
    );
    reg [25:0] count;
   
    always @(posedge ck)begin
            if (count > max) begin
                count <= 26'd0;
            end
            else begin
                count <= count + 26'd1;
            end
        end

    assign tc = (count == max);
endmodule

// EoF