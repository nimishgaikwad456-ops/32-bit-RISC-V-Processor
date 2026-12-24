module next_pc_mux(

    input [31:0] pc_plus4,
    input [31:0] branch_address,
    input [31:0] jump_address,

    input branch,
    input jump,
    input zero,

    output reg [31:0] next_pc

);

always @(*) begin

    if (jump)
        next_pc = jump_address;

    else if (branch && zero)
        next_pc = branch_address;

    else
        next_pc = pc_plus4;

end

endmodule