// `include "P_C.v"
// `include "Instruction_Memory.v"
// `include "Register_File.v"
// `include "Sign_Extend.v"
// `include "ALU.v"
// `include "Control_Unit.v"
// `include "Data_Memory.v"
// `include "PC_Adder.v"
// `include "Mux.v"

module Single_Cycle_Top(
    input clk, rst
);

wire [31:0] PC_Top,PC_plus4,RD_Instr;
wire [31:0] RD1_top,RD2_top,Imm_Ext_Top, SrcB,Result;
wire [1:0] ImmSrc_Top;
wire [2:0] ALU_Control_top;
wire [31:0] ALU_Result,ReadData; 
wire RegWrite,MemWrite,ALUSrc,ResultSrc;

//control unit
Control_Unit Control_Unit(
    .Op(RD_Instr[6:0]), //0 to 6 bits opcode 
    .funct3(RD_Instr[14:12]),
    .funct7(),
    .RegWrite(RegWrite), 
    .ALUSrc(ALUSrc), 
    .MemWrite(MemWrite), 
    .ResultSrc(ResultSrc), 
    .Branch(),
    .ImmSrc(ImmSrc_Top),
    .ALUControl(ALU_Control_top)
    );

P_C PC(
    .clk(clk),
    .rst(rst),
    .PC(PC_Top),
    .PC_Next(PC_plus4)
);

PC_Adder PC_Adder(
    .A(PC_Top),
    .B(32'h4),
    .C(PC_plus4)
);

Instruction_Memory Instruction_Memory(
    .rst(rst),
    .A(PC_Top),
    .RD(RD_Instr)
);
//A1 should get rs1 19:15
Register_File Register_File(
    .clk(clk),
    .rst(rst),
    .WE3(RegWrite),
    .WD3(Result),
    .A3(RD_Instr[11:7]), //rd
    .A1(RD_Instr[19:15]),//rs1
    .A2(RD_Instr[24:20]), //rs2
    .RD1(RD1_top),
    .RD2(RD2_top)
);

Mux Mux_Register_to_ALU(
    .a(RD2_top),
    .b(Imm_Ext_Top),
    .s(ALUSrc),
    .c(SrcB)
);

Sign_Extend Sign_Extend(
    .In(RD_Instr),
    .ImmSrc(ImmSrc_Top[0]), //01, 11 means that immediate is at diff locns
    .Imm_Ext(Imm_Ext_Top)
);

alu ALU(
    .A(RD1_top),
    .B(SrcB),
    .Result(ALU_Result),
    .ALUControl(ALU_Control_top),
    .Z(),
    .N(),
    .V(),
    .C()
);

Data_Memory Data_Memory(
    .A(ALU_Result), //address to fetch data
    .WD(RD2_top),
    .clk(clk),
    .rst(rst), 
    .WE(MemWrite),
    .RD(ReadData)
);

Mux Mux_DataMemory_to_Reg(
    .a(ALU_Result),
    .b(ReadData),
    .s(ResultSrc),
    .c(Result)
);


endmodule