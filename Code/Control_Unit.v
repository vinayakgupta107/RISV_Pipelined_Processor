`include "Alu_decoder.v"
`include "main_decoder.v"

module Control_Unit(
input [6:0] Op, funct7,
input [2:0] funct3,
output RegWrite, ALUSrc, MemWrite, ResultSrc, Branch,
output [1:0] ImmSrc,
output [2:0] ALUControl
);

wire [1:0] ALUOp;

main_decoder main_decoder(
    .op(Op),
    .ResultSRC(ResultSrc), 
    .MemWrite(MemWrite), 
    .ALUSrc(ALUSrc), 
    .RegWrite(RegWrite),  
    .ImmSrc(ImmSrc),
    .ALUop(ALUOp),
    .Branch(Branch)
);

Alu_decoder Alu_decoder(
    .op(Op), 
    .func7(funct7),
    .func3(funct3),
    .ALUop(ALUOp),
    .ALUControl(ALUControl)
); 

endmodule