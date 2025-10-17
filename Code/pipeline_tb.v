//`include "Pipeline_Top.v"
module tb();

    reg clk=0, rst;
    
    always begin
        clk = ~clk;
        #50;
    end

    initial begin
        rst <= 1'b0;
        #200;
        rst <= 1'b1;
        #1000;
        $finish;    
    end


    initial begin
        $readmemh("memfile.txt",dut.Fetch.IMEM.Mem);
        dut.Memory.dmem.data_mem[0]=32'd0;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0);
    end

    Pipeline_top dut (.clk(clk), .rst(rst));
endmodule