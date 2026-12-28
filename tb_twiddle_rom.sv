`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 10:37:40 PM
// Design Name: 
// Module Name: tb_twiddle_rom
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


module tb_twiddle_rom;

    import dsp_pkg::*;
    
    logic [7:0] address; 
    complex16_t twiddle_factor;
    logic error;

    
    twiddle_rom dut (
        .addr(address),
        .W(twiddle_factor)
    );
    
    task automatic check_twiddle_rom(
        input string name, 
        input logic [7:0] test_address,
        input logic signed [15:0] exp_W_r, exp_W_i
    );
         
         address = test_address;
         
         #5;

        // check results
        if (twiddle_factor.re !== exp_W_r || twiddle_factor.im !== exp_W_i) begin
             $error("products incorrect!");
             error = 1'b1;
        end 
        else $display("[%s] PASSED", name);
    
    endtask
    
    initial begin
        error = 1'b0;
        check_twiddle_rom("index 0", '0, 16'd16384, '0);
        check_twiddle_rom("index 64", 16'd64, 16'd11585, -16'd11585);
        check_twiddle_rom("index 128", 16'd128, '0, -16'd16384);
        check_twiddle_rom("index 255", 16'd255, -16'd16382, -16'd201);

        // display results
        if (error == 1'b0) $display("All tests passed!");
        else $display("At least one test failed.");
        
        $finish;
    end
endmodule
