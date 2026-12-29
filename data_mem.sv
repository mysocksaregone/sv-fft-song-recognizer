`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 12:45:02 PM
// Design Name: 
// Module Name: data_mem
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


module data_mem
    import dsp_pkg::*;
(
    input logic clk, 
    
    input logic [8:0] addr_a, // 512 words 
    input logic we_a, 
    input complex16_t data_a_in, 
    output complex16_t data_a_out,
    
    input logic [8:0] addr_b, 
    input logic we_b, 
    input complex16_t data_b_in,
    output complex16_t data_b_out
    
    );
    
    complex16_t mem [512]; 
    
    always @(posedge clk) begin
        if (we_a) mem[addr_a] <= data_a_in; 
        else data_a_out <= mem[addr_a];
        
    end
    
    always @(posedge clk) begin
        if (we_b) mem[addr_b] <= data_b_in;
        else data_b_out <= mem[addr_b];
        
    end
endmodule
