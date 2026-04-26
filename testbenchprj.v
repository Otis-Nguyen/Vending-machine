`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/25/2026 05:25:55 PM
// Design Name: 
// Module Name: testbenchprj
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


module testbenchprj;
   reg [1:0] money;
   reg rst, clk;
   wire done;
prj1 uut(.money(money), .rst(rst), .clk(clk),.done(done));
    initial
        begin
            
            
            rst = 0;
            clk = 0;
            money = 2'b00;
 
            #10 money = 2'b01;
            #10 money = 2'b10;
            #10 money = 2'b00;
            #10 money = 2'b01;
            #10 money = 2'b10;
            #10 money = 2'b00;
            #10 money = 2'b01;
            #10 money = 2'b10;
            #10 money = 2'b00;
            #10 money = 2'b01;
            #10 money = 2'b10;
            
         end
         always #5 clk = ~clk;
endmodule