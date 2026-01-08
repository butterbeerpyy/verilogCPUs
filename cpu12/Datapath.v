module CPU(
	input wire clk,reset

);

wire [31:0] pc_in;
wire [31:0] pc_out;
wire [31:0] insti;
wire [31:0] sig_out,rdata1,rdata2,rdata,aluc,alub;
wire [31:0] add1_out,mux,w_data,shl2_out,add2_out;
wire [4:0] aluctrl;
wire [3:0] aluop;
wire [27:0] shl1_out;
wire [4:0] w_reg;
wire regdst,jump,regwr,branch,memtoreg,memwr,memrd,alusrc;
wire aluz,and_out;

ALU alu(
	.A(rdata1),
	.B(alub),
	.C(aluc),
	.ALUCtrl(aluctrl),
	.Z(aluz)
);

PC pc(
	.clk(clk),
	.reset(reset),
	.D(pc_in),
	.Q(pc_out)
);

IM im(
	.Addr(pc_out),
	.Inst(insti)
);


DM dm(
	.clk(clk),
	.Addr(aluc),
	.R_data(rdata),
	.W_data(rdata2),
	.R(memrd),
	.W(memwr)
);

MCU mcu(
	.OPcode(insti[31:26]),
	.MemtoReg(memtoreg),
	.RegDst(regdst),
	.RegWr(regwr),
	.MemWr(memwr),
	.MemRd(memrd),
	.ALUSrc(alusrc),
	.ALUOp(aluop),
	.Branch(branch),
	.Jump(jump)
);

MUX mux1(
	.A(insti[20:16]),//0
	.B(insti[15:11]),//1
	.Z(regdst),
	.C(w_reg[4:0])
);

MUX mux2(
	.A(rdata2),
	.B(sig_out),
	.Z(alusrc),
	.C(alub)
);

MUX mux3(
	.A(add1_out),
	.B(add2_out),
	.Z(and_out),
	.C(mux)//shuchu
);

MUX mux4(
	.A(mux),
	.B({ shl1_out[27:0],add1_out[31:28] }),
	.Z(jump),
	.C(pc_in)
);

MUX mux5(
	.A(aluc),
	.B(rdata),
	.Z(memtoreg),
	.C(w_data)
);

AND and1(
	.A(branch),
	.B(aluz),
	.Y(and_out)
);

ADD add1(
	.A(32'b00000000000000000000000000000100),
	.B(pc_out),
	.C(add1_out)
);

ADD add2(
	.A(add1_out),
	.B(shl2_out),
	.C(add2_out)
);

RF rf(
	.clk(clk),
	.reset(reset),
	.R_Reg2(insti[20:16]),
	.R_Reg1(insti[25:21]),
	.w(regwr),
	.W_data(w_data),
	.W_Reg(w_reg),
	.R_data1(rdata1),
	.R_data2(rdata2)
);

SHL shl1(
	.in_data(insti[25:0]),
	.out_data(shl1_out[27:0])
);

SHL shl2(
	.in_data(sig_out),
	.out_data(shl2_out)
);

SIGEXT sigext(
	.in(insti[15:0]),
	.out(sig_out)
);

ALUCU alucu(
	.funct(insti[5:0]), 
	.ALUOp(aluop),   
	.ALUCtrl(aluctrl)
);

endmodule
