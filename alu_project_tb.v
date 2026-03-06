`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.03.2026 12:50:05
// Design Name: 
// Module Name: alu_project_tb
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

 `timescale 1ns/1ps

module alu_project_tb;

reg clk;
reg rst;
reg en;

reg [15:0] A;
reg [15:0] B;
reg [3:0] op_sel;

wire [15:0] result;
wire valid;
wire overflow;
wire div_zero;

// DUT Instantiation
alu_project DUT
(
    .clk(clk),
    .rst(rst),
    .en(en),
    .op_sel(op_sel),
    .A(A),
    .B(B),
    .result(result),
    .valid(valid),
    .overflow(overflow),
    .div_zero(div_zero)
);

// Clock generation
always #5 clk = ~clk;

initial
begin

// Initialization
clk = 0;
rst = 1;
en  = 0;
A   = 0;
B   = 0;
op_sel = 0;

// Reset
#10;
rst = 0;
en = 1;

// ADD
A = 10; B = 5; op_sel = 4'b0000;
#10;

// SUB
A = 15; B = 5; op_sel = 4'b0001;
#10;

// AND
A = 8; B = 3; op_sel = 4'b0010;
#10;

// OR
A = 8; B = 2; op_sel = 4'b0011;
#10;

// XOR
A = 9; B = 3; op_sel = 4'b0100;
#10;

// MUL
A = 4; B = 3; op_sel = 4'b0101;
#10;

// DIV
A = 12; B = 3; op_sel = 4'b0110;
#10;

// DIV BY ZERO
A = 12; B = 0; op_sel = 4'b0110;
#10;

// SHIFT LEFT
A = 8; B = 0; op_sel = 4'b0111;
#10;

// SHIFT RIGHT
A = 8; B = 0; op_sel = 4'b1000;
#10;

$finish;

end

endmodule