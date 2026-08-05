module Single_Cycle_Core(
    input wire clk,
    input wire reset,
    input wire [31:0] Instr,
    input wire [31:0] ReadData,

    output wire [31:0] PC,
    output wire MemWrite,
    output wire [31:0] ALUResult,
    output wire [31:0] WriteData,

    // Debug Signals
    output wire reg_write,
    output wire alu_src,
    output wire jump,
    output wire pc_src,
    output wire zero,
    output wire [3:0] alu_cc,
    output wire [6:0] opcode,
    output wire [2:0] funct3,
    output wire [6:0] funct7
);

wire ALUSrc, RegWrite, Jump, Zero, PCSrc;
wire [1:0] ResultSrc, ImmSrc;
wire [3:0] ALUControl;

assign reg_write = RegWrite;
assign alu_src   = ALUSrc;
assign jump      = Jump;
assign pc_src    = PCSrc;
assign zero      = Zero;
assign alu_cc    = ALUControl;

assign opcode = Instr[6:0];
assign funct3 = Instr[14:12];
assign funct7 = Instr[31:25];

Control_Unit Control_inst(
    .op(Instr[6:0]),
    .funct3(Instr[14:12]),
    .funct7b5(Instr[30]),
    .Zero(Zero),
    .ResultSrc(ResultSrc),
    .MemWrite(MemWrite),
    .PCSrc(PCSrc),
    .ALUSrc(ALUSrc),
    .RegWrite(RegWrite),
    .Jump(Jump),
    .ImmSrc(ImmSrc),
    .ALUControl(ALUControl)
);

Core_Datapath Datapath_inst(
    .clk(clk),
    .reset(reset),
    .ResultSrc(ResultSrc),
    .PCSrc(PCSrc),
    .ALUSrc(ALUSrc),
    .RegWrite(RegWrite),
    .ImmSrc(ImmSrc),
    .ALUControl(ALUControl),
    .Instr(Instr),
    .ReadData(ReadData),
    .Zero(Zero),
    .PC(PC),
    .ALUResult(ALUResult),
    .WriteData(WriteData)
);

endmodule
