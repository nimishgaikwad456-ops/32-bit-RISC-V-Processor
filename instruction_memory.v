module instruction_memory(

    input [31:0] address,
    output [31:0] instruction

);

reg [31:0] memory [0:255];

integer i;

initial begin

    memory[0] = 32'h00500093;
    memory[1] = 32'h00A00113;
    memory[2] = 32'h002081B3;
    memory[3] = 32'h00302023;
    memory[4] = 32'h00002203;

    for(i = 5; i < 256; i = i + 1)
        memory[i] = 32'h00000013;   // NOP

end

assign instruction = memory[address[31:2]];

endmodule