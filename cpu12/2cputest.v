module cpu_test2;
reg clk2,reset2;
CPU2 cpu2(
    .clk(clk2), 
	.reset(reset2)
);
initial begin  
	clk2 = 0;
        reset2 = 1;
 	#20 reset2 = 1;
 	#20 reset2 = 0;
end

always begin
	#5 clk2 = ~clk2;
end

endmodule

