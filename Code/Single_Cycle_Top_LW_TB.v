//`include "Single_Cycle_Top_LW.v"
module Single_Cycle_Top_TB();

reg clk=1'b1, rst;

Single_Cycle_Top Single_Cycle_Top(
    .clk(clk),
    .rst(rst)
);

initial begin
    $dumpfile("Single_Cycle.vcd");
    $dumpvars(0);
end

always begin
    clk = ~clk;
    #50;
end

initial begin
rst =1'b0;
#100;
rst=1'b1;
#300;
$finish;
end

initial begin
    $readmemh("memfile.txt",Single_Cycle_Top.Instruction_Memory.Mem);
end

initial begin
    //Lw
    //Single_Cycle_Top.Instruction_Memory.Mem[0]=32'hFFC4A303;
    //Single_Cycle_Top.Instruction_Memory.Mem[1]=32'h00832383;
    //sw
    // Single_Cycle_Top.Instruction_Memory.Mem[0]=32'h0064A423;
    // Single_Cycle_Top.Instruction_Memory.Mem[1]=32'h00B62423;
    //Rtype
    //Single_Cycle_Top.Instruction_Memory.Mem[0]=32'h0062E233;
    //i type
    //Single_Cycle_Top.Instruction_Memory.Mem[0]=32'h00500293;

    Single_Cycle_Top.Data_Memory.data_mem[28]=32'h00000020;
    Single_Cycle_Top.Data_Memory.data_mem[40]=32'h00000002;
    
    Single_Cycle_Top.Register_File.Registers[9]=32'h00000020;
    
    Single_Cycle_Top.Register_File.Registers[5]=32'h00000005;
    Single_Cycle_Top.Register_File.Registers[6]=32'h00000004;
    Single_Cycle_Top.Register_File.Registers[11]=32'h00000028;
    Single_Cycle_Top.Register_File.Registers[12]=32'h00000030; 
end
 
endmodule