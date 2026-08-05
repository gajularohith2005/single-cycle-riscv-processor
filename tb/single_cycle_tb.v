`timescale 1ns/1ps

module Single_Cycle_Top_tb;

    // Inputs
    reg clk;
    reg reset;

    // Outputs
    wire [31:0] WriteData;
    wire [31:0] DataAddr;
    wire MemWrite;

    // Debug Signals
    wire reg_write;
    wire alu_src;
    wire jump;
    wire pc_src;
    wire zero;
    wire [3:0] alu_cc;
    wire [6:0] opcode;
    wire [2:0] funct3;
    wire [6:0] funct7;
    wire [31:0] PC;

    wire [31:0] instruction_code;
    wire [4:0] read_reg_num1;
    wire [4:0] read_reg_num2;
    wire [4:0] write_reg;

    // Instantiate DUT
    Single_Cycle_Top DUT (
        .clk(clk),
        .reset(reset),

        .WriteData(WriteData),
        .DataAddr(DataAddr),
        .MemWrite(MemWrite),

        .reg_write(reg_write),
        .alu_src(alu_src),
        .jump(jump),
        .pc_src(pc_src),
        .zero(zero),
        .alu_cc(alu_cc),
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .PC(PC),

        .instruction_code(instruction_code),
        .read_reg_num1(read_reg_num1),
        .read_reg_num2(read_reg_num2),
        .write_reg(write_reg)
    );

    // Clock Generation (10 ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset Sequence
    initial begin
        reset = 1;
        #20;
        reset = 0;

        // Run simulation
        #500;
        $finish;
    end

    // Monitor important signals
    initial begin
        $display("---------------------------------------------------------------------------------------------");
        $display("Time\tPC\t\tInstruction\tOpcode\tALUCtrl\tALURes\t\tMemWr\tRegWr");
        $display("---------------------------------------------------------------------------------------------");

        $monitor("%0t\t%h\t%h\t%b\t%h\t%h\t%b\t%b",
                 $time,
                 PC,
                 instruction_code,
                 opcode,
                 alu_cc,
                 DataAddr,
                 MemWrite,
                 reg_write);
    end



endmodule
