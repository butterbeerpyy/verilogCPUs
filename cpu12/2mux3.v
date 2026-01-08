module MUX3(
	input [1:0]PCSrc,
	input [31:0] A,B,C,
	output reg [31:0] D
);

always @(*) begin
    	case(PCSrc)
        	2'b00: D = A; 
        	2'b01: D = B; 
        	2'b10: D = C;  
        	default: D = 32'b0; 
    	endcase
end

endmodule
