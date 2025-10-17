module Instruction_Memory(
    input [31:0] A,
    input rst,
    output [31:0] RD
);
//Instruction memory
reg [31:0] Mem[1023:0];

assign RD = (rst==1'b0)? {32{1'b0}} : Mem[A[31:2]];
//every clk pc gets updated and taking the updated pc to fectch instr so that will be seq this will be comb 
// initial begin
// Mem[0] = 32'hFFC4A303;
// end

endmodule