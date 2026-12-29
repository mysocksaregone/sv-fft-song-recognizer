`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 01:16:52 PM
// Design Name: 
// Module Name: tb_data_mem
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


module tb_data_mem;
    import dsp_pkg::*;
    
    logic clk = 0; 
    
    logic [8:0] addr_a;  // 512 words 
    logic we_a; 
    complex16_t data_a_in;
    complex16_t data_a_out;
    
    logic [8:0] addr_b; 
    logic we_b; 
    complex16_t data_b_in;
    complex16_t data_b_out;
    
    data_mem dut (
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
    
    complex16_t expected [512];
    logic error; 
    
    always #5 clk = ~clk;
    
    // write on negedge so the inputs never change 
    // at the same time memory samples them 
    
    initial begin 
        error = 1'b0; 
        
        for (int i = 0; i < 512; i += 2) begin
            @(negedge clk)
            we_a = 1; 
            we_b = 1; 
            addr_a = i; 
            addr_b = i + 1; 
            
            data_a_in.re = i * 3; 
            data_a_in.im = -(i + 1); 
            expected[i] = data_a_in; 
            
            data_b_in.re = (i + 1) * 3; 
            data_b_in.im = -(i + 2); 
            expected[i+1] = data_b_in; 
        end
        
        for (int i = 0; i < 512; i += 2) begin
            @(negedge clk)
            we_a = 0; 
            we_b = 0;
            
            // swap ports to prove shared memory 
            addr_a = i + 1; 
            addr_b = i; 
            
            @(negedge clk); // wait for one rising edge to pass 
            
            if (data_a_out !== expected[i + 1]) begin
                error = 1'b1;
                $display("FAIL in port A, addr %0d", i+1);
            end
            
            if (data_b_out !== expected[i]) begin
                error = 1'b1;
                $display("FAIL port B, addr %0d", i);
            end
        end
        
        if (!error) $display("All tests passed!"); 
        else $display("At least one test failed."); 
        $finish;
    end
 
endmodule
