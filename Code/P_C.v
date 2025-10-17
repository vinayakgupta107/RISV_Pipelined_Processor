module P_C(
    input [31:0] PC_Next,
    input clk,rst,
    output reg [31:0] PC
);

always@(posedge clk , negedge rst)begin
    if(~rst)
        PC <= {32{1'b0}};
    else
        PC <= PC_Next;
end
//if reset 0 else the PC next will be our pc for present because we need to execute that PC corresponding instruction for the next clock cycle

endmodule