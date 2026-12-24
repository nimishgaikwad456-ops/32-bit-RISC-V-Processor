`timescale 1ns/1ps

module data_memory_tb;

reg clk;
reg memRead;
reg memWrite;

reg [31:0] address;
reg [31:0] writeData;

wire [31:0] readData;

data_memory uut(

.clk(clk),
.memRead(memRead),
.memWrite(memWrite),

.address(address),
.writeData(writeData),

.readData(readData)

);

always #5 clk = ~clk;

initial
begin

clk = 0;

memRead = 0;
memWrite = 0;

address = 0;
writeData = 0;

#10;

// Write 100 to Address 0
memWrite = 1;
address = 0;
writeData = 100;

#10;

memWrite = 0;

// Read Address 0
memRead = 1;
address = 0;

#10;

// Write 200 to Address 4
memRead = 0;
memWrite = 1;
address = 4;
writeData = 200;

#10;

memWrite = 0;

// Read Address 4
memRead = 1;
address = 4;

#10;

// Read Empty Address 8
address = 8;

#10;

$finish;

end

endmodule