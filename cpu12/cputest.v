module cpu_test;
reg clk,reset;
CPU cpu(
        .clk(clk), 
	.reset(reset)
);
initial begin  
	clk = 0;
        reset = 1;
 	#20 reset = 1;
 	#20 reset = 0;
end

always begin
	#5 clk = ~clk;
end

endmodule
