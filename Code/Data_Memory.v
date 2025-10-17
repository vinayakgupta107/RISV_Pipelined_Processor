module Data_Memory(
    input [31:0] A,WD,
    input clk, rst, WE,
    output [31:0] RD
);
reg [31:0] data_mem[1023:0];
//read
assign RD = (~rst)? {32{1'b0}}:data_mem[A];

//write 
always@(posedge clk)begin
if(WE)
    data_mem[A]<=WD;
end

// initial begin
//     data_mem[28]=32'h00000020;
// end

endmodule