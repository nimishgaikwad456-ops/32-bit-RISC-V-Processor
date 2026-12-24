`timescale 1ns/1ps

module alu_control_tb;

reg [1:0] aluOp;
reg [2:0] funct3;
reg [6:0] funct7;

wire [3:0] aluControl;

alu_control uut(

.aluOp(aluOp),
.funct3(funct3),
.funct7(funct7),
.aluControl(aluControl)

);

initial
begin

// LW
aluOp = 2'b00;
funct3 = 3'b000;
funct7 = 7'b0000000;
#10;

// BEQ
aluOp = 2'b01;
#10;

// ADD
aluOp = 2'b10;
funct3 = 3'b000;
funct7 = 7'b0000000;
#10;

// SUB
aluOp = 2'b10;
funct3 = 3'b000;
funct7 = 7'b0100000;
#10;

// AND
aluOp = 2'b10;
funct3 = 3'b111;
#10;

// OR
aluOp = 2'b10;
funct3 = 3'b110;
#10;

// XOR
aluOp = 2'b10;
funct3 = 3'b100;
#10;

// SLT
aluOp = 2'b10;
funct3 = 3'b010;
#10;

$finish;

end

endmodule