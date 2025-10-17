// `include "P_C.v"
// `include "PC_Adder.v"
// `include "Mux.v"
// `include "Instruction_Memory.v"

module fetch_cycle(
    clk, rst, PCSrcE, PCTargetE, InstrD, PCD, PCPlus4D
);
//input output
input clk,rst;
input PCSrcE;
input [31:0] PCTargetE; 
output [31:0] InstrD, PCD, PCPlus4D;

//interim
wire [31:0] PC_F, PCF, PCPlus4F;
wire [31:0] InstrF;
reg [31:0] InstrF_reg, PCF_reg, PCPlus4F_reg;
//mux
Mux PC_MUX(
    .a(PCPlus4F),
    .b(PCTargetE),
    .c(PC_F),
    .s(PCSrcE)
);

//PC counter
P_C Program_counter(
    .PC_Next(PC_F), 
    .clk(clk),
    .rst(rst),
    .PC(PCF) 
);

// instr mem
Instruction_Memory IMEM(
    .A(PCF),
    .rst(rst),
    .RD(InstrF)
);

//PC adder
PC_Adder PC_Adder(
    .A(PCF),
    .B(32'h00000004),
    .C(PCPlus4F)
);

//Fetch cycle Register logic saving them in reg for next cycle
always @(posedge clk or negedge rst) begin
    if(rst==1'b0) begin
        InstrF_reg <= 32'd0;
        PCF_reg <= 32'd0;
        PCPlus4F_reg <= 32'd0;
    end
    else begin
        InstrF_reg <= InstrF;
        PCF_reg <= PCF;
        PCPlus4F_reg <= PCPlus4F;
    end

end

//decalring both ip and op as wires instead of op as reg
assign InstrD = (rst==1'b0)? 32'd0 : InstrF_reg;
assign PCD = (rst==1'b0)? 32'd0 : PCF_reg;
assign PCPlus4D = (rst==1'b0)? 32'd0 : PCPlus4F_reg;

endmodule