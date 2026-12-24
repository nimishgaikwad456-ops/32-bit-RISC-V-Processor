`timescale 1ns/1ps

module writeback_mux_tb;

reg memToReg;

reg [31:0] aluResult;
reg [31:0] memoryData;

wire [31:0] writeBackData;

writeback_mux uut(

.memToReg(memToReg),
.aluResult(aluResult),
.memoryData(memoryData),
.writeBackData(writeBackData)

);

initial begin

aluResult = 32'd50;
memoryData = 32'd999;

memToReg = 0;
#10;

memToReg = 1;
#10;

$finish;

end

endmodule