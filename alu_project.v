`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.03.2026 12:33:52
// Design Name: 
// Module Name: alu_project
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


module alu_project #(parameter WIDTH = 16)
(
    input clk,
    input rst,
    input en,
    input [3:0] op_sel,
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,

    output reg [WIDTH-1:0] result,
    output reg valid,
    output reg overflow,
    output reg div_zero
);

reg [WIDTH-1:0] A_r;
reg [WIDTH-1:0] B_r;
reg [3:0] op_r;

/* -------- Stage 1 : Input Register -------- */

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        A_r <= 0;
        B_r <= 0;
        op_r <= 0;
    end
    else if(en)
    begin
        A_r <= A;
        B_r <= B;
        op_r <= op_sel;
    end
end

/* -------- Stage 2 : ALU Operation -------- */

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        result <= 0;
        valid <= 0;
        overflow <= 0;
        div_zero <= 0;
    end

    else
    begin
        overflow <= 0;
        div_zero <= 0;
        valid <= 1;

        case(op_r)

        4'b0000: result <= A_r + B_r;

        4'b0001: result <= A_r - B_r;

        4'b0010: result <= A_r & B_r;

        4'b0011: result <= A_r | B_r;

        4'b0100: result <= A_r ^ B_r;

        4'b0101: result <= A_r * B_r;

        4'b0110:
        begin
            if(B_r == 0)
            begin
                div_zero <= 1;
                result <= 0;
            end
            else
                result <= A_r / B_r;
        end

        4'b0111: result <= A_r << 1;

        4'b1000: result <= A_r >> 1;

        default: result <= 0;

        endcase
    end
end
endmodule
