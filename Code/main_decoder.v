module main_decoder(
    input [6:0] op,
    //input zero,
    output ResultSRC, MemWrite, ALUSrc, RegWrite, Branch, //PCSrc, 
    output [1:0] ImmSrc,
    output [1:0] ALUop
);

//wire branch;
// in lw and R type this should be high
////RegWrite=1 --> when, LW(0000011), Other I-type(0010011), R-type(0110011)  
assign RegWrite = ((op==7'b0000011)|(op==7'b0110011)|(op==7'b0010011))? 1'b1 :1'b0 ;

// mem write only in sw
//MemWrite=1 --> when S-type(0100011)
assign MemWrite = (op==7'b0100011)? 1'b1 :1'b0 ;

//result src  only in LW
//ResultSrc=1 --> when LW(0000011)
assign ResultSRC = (op==7'b0000011)? 1'b1 :1'b0 ;

//alu src only 1 in LW SW
//ALUSrc=1 --> when, LW(0000011), Other I-type(0010011), S-type(0100011) => Where immediate data
assign ALUSrc = ((op==7'b0000011)|(op==7'b0100011)|(op==7'b0010011))? 1'b1 :1'b0 ;

// branch only in beq
assign Branch = (op==7'b1100011)? 1'b1 :1'b0 ;

//imm
//ImmSrc= 01 --> S-type(0100011), 10 --> B-type(1100011), 00 --> I-type(0010011), xx --> R-type
//ImmSrc[0] ==> 1: S-type, 0: I-type
assign ImmSrc = (op==7'b0100011)? 2'b01: (op==7'b1100011)? 2'b10: 2'b00;

//alu op
//ALUOp = 10: R-type(0110011), 01: B-type(1100011), 00: LW, Other I-type, S-type
assign ALUop = (op==7'b0110011)? 2'b10: (op==7'b1100011)? 2'b01: 2'b00;

//assign PCSrc = branch&zero;

endmodule