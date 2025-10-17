module alu(
        input [31:0] A,B,
        input [2:0] ALUControl,
        output [31:0] Result,
        output Z, N, V, C
);
// all internal wires will be 32 bit
wire [31:0] a_and_b;
wire [31:0] a_or_b;
wire [31:0] b_not;
wire [31:0] mux_b_bn;
wire [31:0] sum; 
reg [31:0] mux_out;
wire [31:0] slt;
wire cout;

//logic unit
assign a_and_b = A&B; //and
assign a_or_b = A|B; //or

//not for b
assign b_not = ~B;

//mux selecting b or b_not
assign mux_b_bn = ALUControl[0] ? b_not : B;

//addition /subtraction
assign {cout,sum} = A + mux_b_bn + ALUControl[0];

//slt
assign slt = {{31{1'b0}},sum[31]};

// mux out
/*assign mux_out = (ALUControl[2:0] == 3'b000) ? sum :
                  (ALUControl[2:0] == 3'b001) ? sum :
                  (ALUControl[2:0] == 3'b010) ? a_and_b : 
                  (ALUControl[2:0] == 3'b011) ? a_or_b :
                  (ALUControl[2:0] == 3'b101) ? slt : 32'h0; 
*/ 
always@* begin
    case(ALUControl[2:0])
    3'b000: mux_out = sum;
    3'b001: mux_out = sum;
    3'b010: mux_out = a_and_b;
    3'b011: mux_out = a_or_b;
    3'b101: mux_out = slt; // 01-> SUB when a-b and sum[31] is 1 indicates A<B so SLT(set less than =1) 
    default: mux_out = 32'h0;
    endcase
end

assign Result = mux_out;

//flags& result
assign Z = &(~mux_out);
assign N = Result[31];
assign C = cout & (~ALUControl[1])  ;
assign V = (~ALUControl[1]) & (A[31] ^ sum[31]) & (~(ALUControl[0] ^ A[31] ^ B[31]));


endmodule