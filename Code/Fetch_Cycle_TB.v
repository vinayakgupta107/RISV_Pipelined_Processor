module tb;
reg clk=1'b0, rst;
reg PCSrcE;
reg [31:0] PCTargetE;
wire [31:0] InstrD, PCD, PCPlus4D;
//dut
Fetch_Cycle Fetch(
    .clk(clk), 
    .rst(rst), 
    .PCSrcE(PCSrcE), 
    .PCTargetE(PCTargetE), 
    .InstrD(InstrD), 
    .PCD(PCD), 
    .PCPlus4D(PCPlus4D)
);

//clk gen
always begin
    clk = ~clk;
    #50;
end

//stimuls
initial begin
    rst <= 1'b0;
    #200;
    rst <= 1'b1;
    PCSrcE <= 1'b0;
    PCTargetE <= 32'h0;
    #500;
    $finish;
end

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0);
end

endmodule