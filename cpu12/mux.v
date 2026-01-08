module MUX(
	input [31:0] A,B,
	input Z,
	output reg [31:0] C
);

always@(*) begin
	case(Z)
		1'b0: C = A;
		1'b1: C = B;
		default: C = 32'b0; 
	endcase
end

endmodule

