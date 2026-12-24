`timescale 1ns/1ps

module alu_src_mux_tb;

reg aluSrc;
reg [31:0] readData2;
reg [31:0] imm;

wire [31:0] aluB;

alu_src_mux uut(

    .aluSrc(aluSrc),
    .readData2(readData2),
    .imm(imm),
    .aluB(aluB)

);

initial begin

    readData2 = 32'd20;
    imm       = 32'd100;

    aluSrc = 0;
    #10;

    aluSrc = 1;
    #10;

    $finish;

end

endmodule