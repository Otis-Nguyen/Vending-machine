`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/25/2026 02:50:38 PM
// Design Name: 
// Module Name: prj1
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


module prj1(money, rst, clk, done);
    input [1:0] money;
    input rst, clk;
    output done;
    
    reg done;
    parameter S0 = 2'b00;
    parameter S5 = 2'b01;
    parameter S10 = 2'b10;
    parameter S15 = 2'b11;
    reg [1:0] current_state, next_state;
    always @(*)
        begin
            case(current_state)
                S0: begin
                    if(money == 2'b00) next_state = S0;
                    else if(money == 2'b01) next_state = S5;
                    else if(money == 2'b10) next_state = S10;
                    end 
                S5:begin
                   if(money== 2'b00) next_state = S5;
                   else if(money == 2'b01) next_state = S10;
                   else if(money == 2'b10) next_state = S15;
                   end
                S10:begin
                    if(money == 2'b00) next_state = S10;
                    else if(money == 2'b01 | money == 2'b10) next_state = S15;
                    end
                 S15: begin
                     if(money == 2'b00) next_state = S0;
                     else if(money == 2'b01) next_state = S5;
                     else if(money == 2'b10) next_state = S10;
                      end
                 default: next_state = S0;
               endcase
       end
    always@(posedge clk) begin
        if(rst) current_state <= S0;
        else current_state <=next_state;
        end
    always@(*) begin
        case(current_state)
             S15:  done = 1'b1;
             default: done = 1'b0;
       endcase
    end                                   
endmodule
