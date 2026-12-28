`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 12:10:02 AM
// Design Name: 
// Module Name: addr_gen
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


module addr_gen(
    input logic [3:0] stage_num,
    input logic [$clog2(256)-1:0] butterfly_num,
    output logic [$clog2(512)-1:0] addr_a,
    output logic [$clog2(512)-1:0] addr_b,
    output logic [$clog2(256)-1:0] addr_W
);
    logic [$clog2(256)-1:0] block;
    logic [$clog2(256)-1:0] mask;
    logic [$clog2(256)-1:0] position; 
    
    assign block = butterfly_num >> stage_num;
    assign mask = (1 << stage_num) - 1;
    assign position = butterfly_num & mask;
    
    
    assign addr_a = (block << (stage_num + 1)) + position;
    assign addr_W = position * (256 / ( 2 ** (stage_num)));
    assign addr_b = addr_a + 2 ** stage_num;
    
endmodule