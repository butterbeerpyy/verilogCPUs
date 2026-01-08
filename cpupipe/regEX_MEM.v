`timescale 1ns / 1ps
module ex_mem_reg
(
    input wire clk,
    input wire reset,

    input wire          EX_MemRead          ,
    input wire          EX_MemWrite         ,
    input wire [31:0]   EX_WriteData        ,
    input wire [4:0]    EX_WriteAddr        ,
    input wire [1:0]    EX_MemtoReg         ,
    input wire          EX_RegWrite         ,
    input wire [31:0]   EX_ALU_out          ,
    input wire [31:0]   EX_PC_Plus_4
);

reg         MemRead     ;
reg         MemWrite    ;
reg [31:0]  WriteData   ;
reg [4:0]   WriteAddr   ;
reg [1:0]   MemtoReg    ;
reg         RegWrite    ;
reg [31:0]  ALU_out     ;
reg [31:0]  PC_Plus_4   ;

initial begin
    MemRead     <= 0;
    MemWrite    <= 0;
    WriteData   <= 0;
    WriteAddr   <= 0;
    MemtoReg    <= 0;
    RegWrite    <= 0;
    ALU_out     <= 0;
    PC_Plus_4   <= 0;
end

always @(posedge clk or posedge reset) begin
    if (reset) begin
        MemRead         <= 0;
        MemWrite        <= 0;
        WriteData       <= 0;
        WriteAddr       <= 0;
        MemtoReg        <= 0;
        RegWrite        <= 0;
        ALU_out         <= 0;
        PC_Plus_4       <= 0;
    end
    else begin
        MemRead         <= EX_MemRead   ;
        MemWrite        <= EX_MemWrite  ;
        WriteData       <= EX_WriteData ;
        WriteAddr       <= EX_WriteAddr ;
        MemtoReg        <= EX_MemtoReg  ;
        RegWrite        <= EX_RegWrite  ;
        ALU_out         <= EX_ALU_out   ;
        PC_Plus_4       <= EX_PC_Plus_4 ;
    end
end

endmodule
