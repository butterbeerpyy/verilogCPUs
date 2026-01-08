module ALUCU2(
	input [5:0] funct, 
	input [1:0] ALUOp,   
	output reg [4:0] ALUCtrl 
);

always @(*) begin
	case(ALUOp)
        	2'b00: ALUCtrl = 5'b01000;  //add
        	2'b01: ALUCtrl = 5'b01100;  //sub
        	2'b10: begin
			case(funct)
                		6'b100000: ALUCtrl = 5'b01000;  //add
                		6'b100001: ALUCtrl = 5'b01001;  //addu
                		6'b100010: ALUCtrl = 5'b01100;  //sub
						6'b100011: ALUCtrl = 5'b01101;  //subu
                		6'b000000: ALUCtrl = 5'b01010; // sll
                		6'b000010: ALUCtrl = 5'b00010; // srl
                		6'b000011: ALUCtrl = 5'b10000; // sra
                		6'b000100: ALUCtrl = 5'b01011; // sllv
                		6'b000110: ALUCtrl = 5'b00011; // srlv
                		6'b000111: ALUCtrl = 5'b10001; // srav
                		6'b100100: ALUCtrl = 5'b00000; // and
						6'b100101: ALUCtrl = 5'b10010; // or
						6'b100110: ALUCtrl = 5'b01110; // xor
						6'b100111: ALUCtrl = 5'b00100; // nor
                		6'b101010: ALUCtrl = 5'b00110; // slt
						6'b101011: ALUCtrl = 5'b00111; // sltu
						6'b011000: ALUCtrl = 5'b10110; // mul
						6'b011001: ALUCtrl = 5'b10111; // mulu
						6'b011010: ALUCtrl = 5'b11110; // div
						6'b011011: ALUCtrl = 5'b11111; // divu
                		default: ALUCtrl = 5'b00000;
            	endcase
        	end
	endcase
end

endmodule

