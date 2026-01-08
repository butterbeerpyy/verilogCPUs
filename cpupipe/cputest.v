`timescale 1ns / 1ps

module tb();

    reg clk;
    reg rst;
    cpupipe cpupipe(clk, rst);

    initial begin
        clk = 0;
        rst = 1; 
        #20;         
        rst = 0;     
    end
    
    always #5 clk <= ~clk;
    
endmodule
