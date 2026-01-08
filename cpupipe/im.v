`timescale 1ns / 1ps

module instmem
(
    input wire [31:0] ReadAddr,
    output wire [31:0] ReadInst
);

    // 定义存储器深度，512代表可以存储512条指令
    parameter MEM_SIZE = 512;
    
    // 定义存储器数组：32位宽，共有 MEM_SIZE 个单元
    reg [31:0] data [0:MEM_SIZE-1];

    // 地址映射逻辑：
    // 因为 PC 是从 0 开始且按 4 递增（0, 4, 8...），
    // 所以 ReadAddr[10:2] 相当于 ReadAddr / 4，直接对应数组索引
    assign ReadInst = data[ReadAddr[10:2]];

    integer i;
    initial begin
        // 1. 初始化存储器为 0 (对应 MIPS 中的 nop 指令)
        for (i = 0; i < MEM_SIZE; i = i + 1) begin
            data[i] = 32'b0;
        end

        // 2. 加载外部文件。注意：$readmemb 读取的是二进制(01)文件
        // 请确保 test1.txt 与你的仿真脚本 .do 文件在同一目录下
        $readmemb("test1.txt", data);
    end

endmodule