`timescale 1ns/1ps

module pc_source_mux_tb;

reg branch;
reg jump;
reg zero;

reg [31:0] pc_plus4;
reg [31:0] branch_address;
reg [31:0] jump_address;

wire [31:0] next_pc;

pc_source_mux uut(

.branch(branch),
.jump(jump),
.zero(zero),

.pc_plus4(pc_plus4),
.branch_address(branch_address),
.jump_address(jump_address),

.next_pc(next_pc)

);

initial begin

pc_plus4 = 32'd104;
branch_address = 32'd200;
jump_address = 32'd500;

branch = 0;
jump = 0;
zero = 0;
#10;

branch = 1;
zero = 1;
#10;

branch = 1;
zero = 0;
#10;

jump = 1;
#10;

$finish;

end

endmodule