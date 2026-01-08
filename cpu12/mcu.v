module MCU(
	input [5:0] OPcode,
	output reg MemtoReg,
	output reg RegDst,
	output reg RegWr,
	output reg MemWr,
	output reg MemRd,
	output reg ALUSrc,
	output reg [3:0] ALUOp,
	output reg Branch,
	output reg Jump
);
always @(*) begin
	RegWr = 1'b0;
	RegDst = 1'b0;
	ALUSrc = 1'b0;
	MemRd = 1'b0;
	MemWr = 1'b0;
	MemtoReg = 1'b0;
	Branch = 1'b0;
	Jump = 1'b0;
	ALUOp = 4'b0000; 

	case (OPcode)
		6'b000000: begin //R
			RegWr = 1'b1;
			RegDst = 1'b1;
			ALUSrc = 1'b0;
			MemtoReg = 1'b0;
			ALUOp = 4'b0010; 
		end
		6'b100011: begin //lw
			RegWr = 1'b1;
			RegDst = 1'b0;
			ALUSrc = 1'b1;
			MemRd = 1'b1;
			MemtoReg = 1'b1;
		end
		6'b101011: begin //sw
			ALUSrc = 1'b1;
			MemWr = 1'b1;
		end
		6'b000100: begin //beq
			ALUSrc = 1'b0;
			Branch = 1'b1;
			ALUOp = 4'b0001; 
		end
		6'b000101: begin //bne
			ALUSrc = 1'b0;
			Branch = 1'b1;
			ALUOp = 4'b1000; 
		end
		6'b000010: begin //j
			Jump = 1'b1;
		end
		6'b001000: begin //addi
			RegWr = 1'b1;
			RegDst = 1'b0;
			ALUSrc = 1'b1;
			MemtoReg = 1'b0;
			ALUOp = 4'b0000;
		end
		6'b001001: begin //addiu
			RegWr = 1'b1;
			RegDst = 1'b0;
			ALUSrc = 1'b1;
			MemtoReg = 1'b0;
			ALUOp = 4'b0000;
		end
		6'b001100: begin //andi
			RegWr = 1'b1;
			RegDst = 1'b0;
			ALUSrc = 1'b1;
			MemtoReg = 1'b0;
			ALUOp = 4'b0011;
		end
		6'b001101: begin //ori
			RegWr = 1'b1;
			RegDst = 1'b0;
			ALUSrc = 1'b1;
			MemtoReg = 1'b0;
			ALUOp = 4'b0100;
		end
		6'b001010: begin //slti
			RegWr = 1'b1;
			RegDst = 1'b0;
			ALUSrc = 1'b1;
			MemtoReg = 1'b0;
			ALUOp = 4'b0101;
		end
		6'b001011: begin //sltiuu
			RegWr = 1'b1;
			RegDst = 1'b0;
			ALUSrc = 1'b1;
			MemtoReg = 1'b0;
			ALUOp = 4'b0110;
		end
		6'b001011: begin //xori
			RegWr = 1'b1;
			RegDst = 1'b0;
			ALUSrc = 1'b1;
			MemtoReg = 1'b0;
			ALUOp = 4'b0111;
		end
	endcase
end
endmodule
