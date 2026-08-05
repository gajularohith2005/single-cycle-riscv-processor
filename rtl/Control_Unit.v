module Control_Unit(
    input wire [6:0] op,
    input wire [2:0] funct3,
    input wire funct7b5,
    input wire Zero,

    output wire [1:0] ResultSrc,
    output wire MemWrite,
    output wire PCSrc,
    output wire ALUSrc,
    output wire RegWrite,
    output wire Jump,
    output wire [1:0] ImmSrc,
    output wire [3:0] ALUControl
);

wire [1:0] ALUop;
wire Branch;

Main_Decoder Main_Decoder_inst (
    .op(op),
    .ResultSrc(ResultSrc),
    .MemWrite(MemWrite),
    .Branch(Branch),
    .ALUSrc(ALUSrc),
    .RegWrite(RegWrite),
    .Jump(Jump),
    .ImmSrc(ImmSrc),
    .ALUop(ALUop)
);

ALU_Decoder ALU_Decoder_inst (
    .opb5(op[5]),
    .funct3(funct3),
    .funct7b5(funct7b5),
    .ALUOp(ALUop),
    .ALUControl(ALUControl)
);

assign PCSrc = (Branch & Zero) | Jump;

endmodule
