module rv32i_cpu(
    input clk,
    input reset,

    output [31:0] pc_out,
    output [31:0] result_out
);
//====================
// Wires
//====================

wire [31:0] pc;
wire [31:0] next_pc;
wire [31:0] instruction;

wire regWrite;
wire memRead;
wire memWrite;
wire memToReg;
wire aluSrc;
wire branch;
wire jump;

wire [1:0] aluOp;

wire [31:0] imm;

wire [31:0] readData1;
wire [31:0] readData2;

wire [3:0] aluControl;

wire [31:0] aluResult;

wire zero;

wire [31:0] memoryData;

wire [31:0] writeBackData;
wire [31:0] pc_plus4;
wire [31:0] branch_address;
wire [31:0] jump_address;

//====================
// Program Counter
//====================

pc PC(

.clk(clk),
.reset(reset),
.next_pc(next_pc),
.pc(pc)

);

//====================
// Instruction Memory
//====================

instruction_memory IM(

.address(pc),
.instruction(instruction)

);

//====================
// Control Unit
//====================

control_unit CU(

.opcode(instruction[6:0]),

.regWrite(regWrite),
.memRead(memRead),
.memWrite(memWrite),
.memToReg(memToReg),
.aluSrc(aluSrc),
.branch(branch),
.jump(jump),
.aluOp(aluOp)

);

//====================
// Immediate Generator
//====================

imm_gen IMM(

.instruction(instruction),
.imm(imm)

);

//====================
// Register File
//====================

register_file RF(

.clk(clk),
.regWrite(regWrite),

.rs1(instruction[19:15]),
.rs2(instruction[24:20]),
.rd(instruction[11:7]),

.writeData(writeBackData),

.readData1(readData1),
.readData2(readData2)

);

//====================
// ALU Control
//====================

alu_control ALUCTRL(

.aluOp(aluOp),
.funct3(instruction[14:12]),
.funct7(instruction[31:25]),

.aluControl(aluControl)

);

//====================
// ALU Source MUX
//====================

wire [31:0] aluB;

alu_src_mux ALU_SRC_MUX(

    .aluSrc(aluSrc),
    .readData2(readData2),
    .imm(imm),

    .aluB(aluB)

);
//====================
// ALU
//====================

alu ALU(

.A(readData1),
.B(aluB),

.aluControl(aluControl),

.result(aluResult),
.zero(zero)

);

//====================
// Data Memory
//====================

data_memory DM(

.clk(clk),

.memRead(memRead),
.memWrite(memWrite),

.address(aluResult),
.writeData(readData2),

.readData(memoryData)

);

//====================
// Write Back MUX
//====================

writeback_mux WB_MUX(

.memToReg(memToReg),

.aluResult(aluResult),
.memoryData(memoryData),

.writeBackData(writeBackData)

);

//====================
// PC + 4 Adder
//====================

pc_adder PC_ADDER(

    .pc(pc),
    .pc_plus4(pc_plus4)

);


//====================
// Branch Adder
//====================

branch_adder BRANCH_ADDER(

    .pc(pc),
    .imm(imm),

    .branch_address(branch_address)

);
assign jump_address = branch_address;


//====================
// PC Source MUX
//====================

pc_source_mux PC_MUX(

    .branch(branch),
    .jump(jump),
    .zero(zero),

    .pc_plus4(pc_plus4),
    .branch_address(branch_address),
    .jump_address(jump_address),

    .next_pc(next_pc)

);
assign pc_out     = pc;
assign result_out = writeBackData;

endmodule