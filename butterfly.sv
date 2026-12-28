`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 10:56:09 PM
// Design Name: 
// Module Name: butterfly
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


module butterfly

    import dsp_pkg::*;
(
    input logic clk,
    input complex16_t a,
    input complex16_t b, 
    input complex16_t W,
    output complex16_t a_out, 
    output complex16_t b_out
    );
    
    logic signed [31:0] temp_re, temp_im; 
    logic signed [31:0] temp_ao_re, temp_ao_im, temp_bo_re, temp_bo_im;
    
    always_comb begin
        temp_re = (b.re * W.re - b.im * W.im) >>> 14; 
        temp_im = (b.re * W.im + b.im * W.re) >>> 14;
        
        temp_ao_re = a.re + temp_re; 
        temp_ao_im = a.im + temp_im;
        temp_bo_re = a.re - temp_re; 
        temp_bo_im = a.im - temp_im;
        
        a_out.re = temp_ao_re >>> 1; 
        a_out.im = temp_ao_im >>> 1;
        b_out.re = temp_bo_re >>> 1;
        b_out.im = temp_bo_im >>> 1;
    end
    
    
endmodule
