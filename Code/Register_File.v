module Register_File(
    input [4:0] A1,A2,A3,
    input clk,rst,WE3,
    input [31:0] WD3,
    output [31:0] RD1,RD2
);
// 2read ports, 1 write port

//memory for reg file
reg [31:0] Registers[31:0];

//read functionality
assign RD1 = (~rst)? {32{1'b0}} : Registers[A1];
assign RD2 = (~rst)? {32{1'b0}} : Registers[A2];
//write functionality
always@(posedge clk) begin
    if(WE3)
        Registers[A3] <= WD3;
end

// initial begin
//     Registers[9] <=32'h00000020;
// end

always@(negedge rst) begin
Registers[0] <= {32{1'b0}};
end

endmodule