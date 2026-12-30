`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/30/2026 12:30:26 AM
// Design Name: 
// Module Name: fft_top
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


module fft_top
    import dsp_pkg::*;
(
    input logic clk,
    input logic rst, 
    input logic start,
    input logic [$clog2(512)-1:0] top_addr_a,
    input logic [$clog2(512)-1:0] top_addr_b,
    output complex16_t data_a, 
    output complex16_t data_b,
    output logic done
    );
        
    logic [3:0] stage_num;
    logic [$clog2(256)-1:0] butterfly_num;
    logic [$clog2(512)-1:0] addr_a;
    logic [$clog2(512)-1:0] addr_b;
    logic [$clog2(256)-1:0] addr_W;
    
    complex16_t data_W;
    
    logic we_a;
    complex16_t data_a_in;
    complex16_t data_a_out; 
    
    logic we_b;
    complex16_t data_b_in;
    complex16_t data_b_out;
    
    fft_controller u_fft_controller (
        .clk(clk), 
        .rst(rst), 
        .start(start), 
        .done(done),
        .we_a(we_a), 
        .we_b(we_b),
        .stage_num(stage_num), 
        .butterfly_num(butterfly_num)
    ); 
    
    addr_gen u_addr_gen (
        .stage_num(stage_num), 
        .butterfly_num(butterfly_num),
        .addr_a(addr_a), 
        .addr_b(addr_b), 
        .addr_W(addr_W)
    );
    
    twiddle_rom u_twiddle_rom (
        .addr(addr_W), 
        .W(data_W)
    ); 
    
    data_mem u_data_mem (
        .clk(clk),
        .addr_a(addr_a), 
        .we_a(we_a), 
        .data_a_in(data_a_in), 
        .data_a_out(data_a_out), 
        .addr_b(addr_b), 
        .we_b(we_b), 
        .data_b_in(data_b_in), 
        .data_b_out(data_b_out)
    ); 
    
    butterfly u_butterfly (
        .clk(clk),
        .a(data_a_out), 
        .b(data_b_out), 
        .W(data_W), 
        .a_out(data_a_in), 
        .b_out(data_b_in)
    );    
    
endmodule
