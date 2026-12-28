`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 04:02:21 PM
// Design Name: 
// Module Name: tb_butterfly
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


module tb_butterfly;
    import dsp_pkg::*;
        
    complex16_t a;
    complex16_t b;
    complex16_t W;
    
    complex16_t a_out; 
    complex16_t b_out;
    
    logic error;
    
    butterfly dut(
        .a(a),
        .b(b),
        .W(W),
        .a_out(a_out),
        .b_out(b_out)
    );
    
    task automatic check_butterfly(
        input string name, 
        input logic signed [15:0] a_r, a_i,
        input logic signed [15:0] b_r, b_i,
        input logic signed [15:0] w_r, w_i,
        input logic signed [15:0] exp_a_r, exp_a_i,
        input logic signed [15:0] exp_b_r, exp_b_i
    );
    
        a.re = a_r;
        a.im = a_i;
        b.re = b_r;
        b.im = b_i;
        W.re = w_r;
        W.im = w_i;
        
        #5;
                
        // check results
        if (a_out.re !== exp_a_r || a_out.im !== exp_a_i ||
        b_out.re !== exp_b_r || b_out.im !== exp_b_i) begin
             $error("products incorrect!");
             error = 1'b1;
        end 
        else $display("[%s] PASSED", name);
    endtask
    
    initial begin 
        error = 1'b0;
        
        check_butterfly("large_overflow_check",
            16'sd30000, 16'sd0,
            16'sd30000, 16'sd0, 
            16'sd16384, 16'sd0,
            16'sd30000, 16'sd0,
            16'sd0, 16'sd0
        );
        
        check_butterfly("negative_odd_rounding", 
            -16'sd4, -16'sd3,
            -16'sd1, 16'sd0,
             16'sd8192,  16'sd0,      // W = 0.5
            -16'sd3,    -16'sd2,      // expected a_out
            -16'sd2,    -16'sd2 
        );        
        
        check_butterfly("twiddle_45_deg_complex",
            16'sd200,   16'sd100,    // a
            16'sd100,   16'sd50,     // b
            16'sd11585,-16'sd11585,  // W = 0.7071 - 0.7071j
            16'sd153,   16'sd32,     // expected a_out
            16'sd47,    16'sd68      // expected b_out
        );
        
        // display results
        if (error == 1'b0) $display("All tests passed!");
        else $display("At least one test failed.");
        
        $finish;
    end

endmodule
