module CPU2(
	input wire clk,reset

);

wire [31:0] pc_in, pc_out, inst; 
wire w, and_out, alu_z;
wire iord, irwr, pcwr, pcwrcond, regdst, regwr, alusrca;
wire [1:0] pcsrc, alusrcb,aluop;
wire memwr, memrd, memtoreg;
wire [31:0] alu_a, alu_b, alu_c;
wire [31:0] sig_out, shl1_out;
wire [27:0] shl2_out;
wire [31:0] addr, r_data, w_data, r_data1, r_data2; 
wire [4:0] w_reg;
wire [31:0] mdr_out, a_out, b_out, alu_out ;
wire [4:0] aluctrl; 

PC2 pc2(
    	.clk(clk),        
    	.reset(reset),
 	.w(w),
    	.D(pc_in),          
    	.Q(pc_out)             
);

ALU2 alu2(
	.A(alu_a),
	.B(alu_b),
	.C(alu_c),
	.ALUCtrl(aluctrl),
	.Z(alu_z)
);

ALUOUT2 aluout2(
	.clk(clk),
	.reset(reset),
	.D(alu_c),
	.Q(alu_out)
);

ALUCU2 alucu2(
	.funct(inst[5:0]),
	.ALUOp(aluop),
	.ALUCtrl(aluctrl)
);

IR2 ir2(
	.w(irwr),
	.clk(clk),
	.rst(reset),
	.D(r_data),
	.op(inst[31:26]),
	.reg1(inst[25:21]),
	.reg2(inst[20:16]),
	.imm(inst[15:0])
);

MCU2 mcu2(
	.clk(clk),
	.reset(reset),
	.IorD(iord),
	.IRWr(irwr),
	.PCWr(pcwr),
	.PCWrCond(pcwrcond),
	.RegDst(regdst),
	.RegWr(regwr),
	.ALUSrcA(alusrca),
	.PCSrc(pcsrc),
	.OPcode(inst[31:26]),
	.MemWr(memwr),
	.MemRd(memrd),
	.MemtoReg(memtoreg),
	.ALUSrcB(alusrcb),
    .ALUOp(aluop)
);
	

MDR2 mdr2(
	.D(r_data),
	.Q(mdr_out),
	.clk(clk),
	.reset(reset)
);

MDR2 A2(
	.D(r_data1),
	.Q(a_out),
	.clk(clk),
	.reset(reset)
);

MDR2 B2(
	.D(r_data2),
	.Q(b_out),
	.clk(clk),
	.reset(reset)
);

MEM2 mem2(
	.Addr(addr),
	.W_data(b_out),
	.R(memrd),
	.W(memwr),
	.R_data(r_data)
);

MUX mmux1(
    .Z(iord),    
    .A(pc_out),   
    .B(alu_out),    
    .C(addr)        
);

MUX mmux2(
    .Z(regdst),   
    .A(inst[20:16]),    
    .B(inst[15:11]),      
    .C(w_reg)  
);

MUX mmux3(
    .Z(memtoreg),   
    .A(alu_out),    
    .B(mdr_out),      
    .C(w_data)     
);

MUX mmux4(
    .Z(alusrca),    
    .A(pc_out),        
    .B(a_out),    
    .C(alu_a)       
);

MUX4 mmux5(
    .ALUSrcB(alusrcb),  
    .A(b_out),     
    .B(32'b00000000000000000000000000000100), 
    .C(sig_out), 
    .D(shl1_out),       
    .E(alu_b) 
);

MUX3 mmux6(
	.PCSrc(pcsrc),
	.A(alu_c),
	.B(alu_out),
	.C({shl2_out[27:0], pc_out[31:28]}),
	.D(pc_in)
);

OR2 or2(
	.A(and_out),
	.B(pcwr),
	.Y(w)
);

RF2 rf2(
    .clk(clk),
    .R_Reg1(inst[25:21]), 
    .R_Reg2(inst[20:16]),  
	.w(regwr),
	.W_data(w_data), 
	.W_Reg(w_reg),  
    .R_data1(r_data1),    
    .R_data2(r_data2)      
);

SIGEXT sigext2(
    .in(inst[15:0]),
    .out(sig_out)
);

SHL shl21(
    .in_data(sig_out),
    .out_data(shl1_out)
);

SHL shl22(
    .in_data(inst[25:0]),
    .out_data(shl2_out)
);

AND and2(
    .A(pcwrcond),
    .B(alu_z),
    .Y(and_out)
);

endmodule
