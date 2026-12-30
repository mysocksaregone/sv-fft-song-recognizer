`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 01:49:31 PM
// Design Name: 
// Module Name: fft_controller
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


module fft_controller
    import dsp_pkg::*;
(
    input logic clk, 
    input logic rst, 
    input logic start, 
    output logic done,
    output logic we_a,
    output logic we_b,
    output logic [3:0] stage_num, 
    output logic [$clog2(256)-1:0] butterfly_num

    );
        
    typedef enum logic [2:0]{
        IDLE = 3'd0, // wait for start
        GEN_ADDRs = 3'd1, // generate the addresses for complex factors 
        RETRIEVE = 3'd2, // get the factors from memory 
        CALCULATE = 3'd3, // load or store access to data memory
        WRITEBACK = 3'd4 // write dest reg and update PC
    } state_t;
    
    state_t state, next_state;
    
    always_ff @(posedge clk) begin

        if (rst) begin
            state <= IDLE;
            stage_num <= '0; 
            butterfly_num <= '0;
        end else begin
            state <= next_state;
            
            if (state == IDLE) begin
                stage_num <= '0; 
                butterfly_num <= '0;
            end
            
            if (state == WRITEBACK) begin
                butterfly_num <= butterfly_num + 1;
                
                if (butterfly_num == 255) 
                    stage_num <= stage_num + 1; 
            end
        end
    end
    
    // next state logic 
    always_comb begin
        next_state = state;
        we_a = 1'b0; 
        we_b = 1'b0; 
        done = 1'b0; 

        case (state)
            IDLE: if (start) next_state = GEN_ADDRs;
            GEN_ADDRs: next_state = RETRIEVE;
            RETRIEVE: next_state = CALCULATE;
            CALCULATE: next_state = WRITEBACK;
            WRITEBACK: begin
                we_a = 1'b1; 
                we_b = 1'b1;
                
                if (stage_num != 4'd8 || butterfly_num != 8'd255)
                    next_state = GEN_ADDRs; 
                else begin
                    next_state = IDLE;
                    done = 1'b1; 
                end
            end
            
            default: next_state = IDLE;
        endcase
    end
    
endmodule
