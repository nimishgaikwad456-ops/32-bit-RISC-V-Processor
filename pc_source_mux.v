module pc_source_mux(

    input branch,
    input jump,
    input zero,

    input [31:0] pc_plus4,
    input [31:0] branch_address,
    input [31:0] jump_address,

    output [31:0] next_pc

);

assign next_pc =
        (jump) ? jump_address :
        (branch && zero) ? branch_address :
        pc_plus4;

endmodule