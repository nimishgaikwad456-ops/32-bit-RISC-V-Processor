`timescale 1ns/1ps

module rv32i_cpu_tb;

reg clk;
reg reset;

// Outputs from CPU
wire [31:0] pc_out;
wire [31:0] result_out;

// CPU
rv32i_cpu uut(
    .clk(clk),
    .reset(reset),
    .pc_out(pc_out),
    .result_out(result_out)
);

// Clock generation
always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #200;

    $finish;
end

endmodule