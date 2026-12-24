module writeback_mux(

    input memToReg,

    input [31:0] aluResult,
    input [31:0] memoryData,

    output [31:0] writeBackData

);

assign writeBackData =
        (memToReg) ? memoryData : aluResult;

endmodule