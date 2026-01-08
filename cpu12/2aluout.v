module ALUOUT2(
	input clk,
	input reset,
	input [31:0] D,
	output [31:0] Q
);

reg [31:0] mem;

always @(posedge clk or posedge reset) begin
	if (reset)
        	mem <= 32'b0;
        else
        	mem <= D; 
end

assign Q = mem;

endmodule
