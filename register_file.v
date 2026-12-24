module register_file(

    input clk,
    input regWrite,

    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,

    input [31:0] writeData,

    output [31:0] readData1,
    output [31:0] readData2

);

reg [31:0] registers [0:31];

integer i;

// Initialize all registers to 0
initial begin
    for(i=0;i<32;i=i+1)
        registers[i]=32'b0;
end

// Read ports (combinational)
assign readData1 = registers[rs1];
assign readData2 = registers[rs2];

// Write port (synchronous)
always @(posedge clk)
begin

    if(regWrite && rd!=0)
        registers[rd] <= writeData;

    registers[0] <= 32'b0;

end

endmodule