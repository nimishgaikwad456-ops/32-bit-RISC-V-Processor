`timescale 1ns/1ps

module next_pc_mux_tb;

reg [31:0] pc_plus4;
reg [31:0] branch_address;
reg [31:0] jump_address;

reg branch;
reg jump;
reg zero;

wire [31:0] next_pc;

next_pc_mux uut(

    .pc_plus4(pc_plus4),
    .branch_address(branch_address),
    .jump_address(jump_address),

    .branch(branch),
    .jump(jump),
    .zero(zero),

    .next_pc(next_pc)

);

initial begin

    pc_plus4 = 32'd104;
    branch_address = 32'd200;
    jump_address = 32'd400;

    // Normal execution
    branch = 0;
    jump = 0;
    zero = 0;
    #10;

    // Branch taken
    branch = 1;
    jump = 0;
    zero = 1;
    #10;

    // Branch not taken
    branch = 1;
    jump = 0;
    zero = 0;
    #10;

    // Jump
    branch = 0;
    jump = 1;
    zero = 0;
    #10;

    $finish;

end

endmodule