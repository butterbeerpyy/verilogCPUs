module PC2(
	input clk,
	input reset,
	input w,
	input [31:0] D,
	output reg [31:0] Q
);

always @(posedge clk or posedge reset) begin
    	if (reset) begin
        	Q <= 32'b0;
    	end 
	else if (w) begin
        	Q <= D; 
    	end
end

endmodule