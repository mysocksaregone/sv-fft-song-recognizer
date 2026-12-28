`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 03:48:22 PM
// Design Name: 
// Module Name: tb_addr_gen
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


module tb_addr_gen;
    logic [3:0] stage_num;
    logic [$clog2(256)-1:0] butterfly_num;
    logic [$clog2(512)-1:0] addr_a;
    logic [$clog2(512)-1:0] addr_b;
    logic [$clog2(256)-1:0] addr_W;
    
    logic error; 
    int half, block_size, bfly;
    
    addr_gen dut (
            .stage_num(stage_num),
            .butterfly_num(butterfly_num),
            .addr_a(addr_a),
            .addr_b(addr_b),
            .addr_W(addr_W)
        );
        
    initial begin
        error = 1'b0;
        
        for (int i = 0; i < 4'd9; i++) begin
            stage_num = i;
            half = 2 ** stage_num;
            block_size = 2 * half;
            bfly = 0; // reset once per stage
            
            for (int start = 0; start < 512; start += block_size) begin
                for (int pos = 0; pos < half; pos++) begin
                    butterfly_num = bfly;
                    #2; // give time for values to settle
                    
                    if (addr_a !== start + pos || addr_b !== start + pos + half ||
                    addr_W !== pos * (512/ block_size)) begin
                        error = 1'b1;
                        $display("FAIL at stage %0d", i);
                    end
                    
                    bfly++;
                end
            end
        end
        
        if (error == 1'b0) $display("All tests passed!");
        else $display("At least one test failed.");
        
        $finish;
    end
        
endmodule
