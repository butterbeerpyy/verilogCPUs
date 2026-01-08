module ALU(
	input [31:0] A,B,
	input [4:0] ALUCtrl,
	output reg[31:0] C,
	output reg Z
);
initial begin
	C=32'b0;
	Z=1'b0;
end
always@(*) begin
	case(ALUCtrl)
		5'b01000: C = $signed(A) + $signed(B); //add
		5'b01001: C = A + B; //addu
		5'b01100: C = $signed(A) - $signed(B);//sub
		5'b01101: C = A - B;//subu
		5'b00000: C = A & B;//and
		5'b10010: C = A | B;//or
		5'b00110: C = ($signed(A) < $signed(B)) ? 32'b1 : 32'b0; //slt
		5'b00111: C = (A < B) ? 32'b1 : 32'b0; //sltu
		5'b01110: C = A ^ B;//xor
        5'b00100: C = ~(A | B);//nor
        5'b01010: C = B << A;//sll
		5'b01011: C = B << A;//sllv
        5'b00010: C = B >> A;//srl
		5'b00011: C = B >> A;//srlv
        5'b10000: C = $signed(B) >>> A;//sra
		5'b10001: C = $signed(B) >>> A;//srav
		5'b10110: C = $signed(A) * $signed(B);//mul
		5'b10111: C = A * B;//mulu
		5'b11110: C = $signed(A) / $signed(B);//div
		5'b11111: C = A / B;//divu
		5'b01111: C = (A != B) ? 32'b1 : 32'b0;// bne
		default: begin
			C=32'b0;
			Z=1'b0;
		end
	endcase
	Z = (C == 32'b0) ? 1'b1 : 1'b0;
end
endmodule