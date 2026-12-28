`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 07:13:31 PM
// Design Name: 
// Module Name: twiddle_rom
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


module twiddle_rom
    import dsp_pkg::*;

(
    input logic [7:0] addr,
    output complex16_t W
);
    
    localparam real PI = 3.14159265358979323846;    
    complex16_t rom [0:255];
    
    initial begin    
        for (int i = 0; i < 256; i++) begin
            rom[i].re = int'($rtoi($cos((2.0 * PI * i)/512.0) * 16384.0));
            rom[i].im = -(int'($rtoi($sin((2.0 * PI * i)/512.0) * 16384.0)));
        end
    end
    
    assign W = rom[addr];
    
endmodule
