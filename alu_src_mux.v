module alu_src_mux(

    input aluSrc,
    input [31:0] readData2,
    input [31:0] imm,

    output [31:0] aluB

);

assign aluB = (aluSrc) ? imm : readData2;

endmodule