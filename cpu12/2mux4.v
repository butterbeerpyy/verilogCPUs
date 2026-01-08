module MUX4(
	input [1:0] ALUSrcB,
	input [31:0] A,B,C,D,
	output reg [31:0] E
);

always @(*) begin
    	case(ALUSrcB)
        	2'b00: E = A; 
        	2'b01: E = B; 
        	2'b10: E = C;  
        	2'b11: E = D; 
        	default: E = 32'b0; 
    	endcase
end

endmodule