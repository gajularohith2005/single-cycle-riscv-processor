module Single_Cycle_Top(
    input clk,
    input reset,

    output [31:0] WriteData,
    output [31:0] DataAddr,
    output MemWrite,

    output reg_write,
    output alu_src,
    output jump,
    output pc_src,
    output zero,
    output [3:0] alu_cc,
    output [6:0] opcode,
    output [2:0] funct3,
    output [6:0] funct7,
    output [31:0] PC,

    output [31:0] instruction_code,
    output [4:0] read_reg_num1,
    output [4:0] read_reg_num2,
    output [4:0] write_reg
);

wire [31:0] Instr, ReadData;

Single_Cycle_Core core_top (
    .clk(clk),
    .reset(reset),
    .Instr(Instr),
    .ReadData(ReadData),

    .PC(PC),
    .MemWrite(MemWrite),
    .ALUResult(DataAddr),
    .WriteData(WriteData),

    .reg_write(reg_write),
    .alu_src(alu_src),
    .jump(jump),
    .pc_src(pc_src),
    .zero(zero),
    .alu_cc(alu_cc),
    .opcode(opcode),
    .funct3(funct3),
    .funct7(funct7)
);

Instruction_Memory Instr_Memory(
    .A(PC),
    .RD(Instr)
);

Data_Memory Data_Memory(
    .clk(clk),
    .WE(MemWrite),
    .A(DataAddr),
    .WD(WriteData),
    .RD(ReadData)
);


assign instruction_code = Instr;
assign read_reg_num1 = Instr[19:15];
assign read_reg_num2 = Instr[24:20];
assign write_reg     = Instr[11:7];

endmodule
