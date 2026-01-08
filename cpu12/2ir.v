module IR2(
    input w,
    input clk,
    input rst, 
    input [31:0] D,
    output reg [5:0] op,
    output reg [4:0] reg1, reg2,
    output reg [15:0] imm
);


always @(posedge clk or posedge rst) begin
    if (rst) begin
        op <= 6'b0;   // 初始化 op
        reg1 <= 5'b0; // 初始化 reg1
        reg2 <= 5'b0; // 初始化 reg2
        imm <= 16'b0; // 初始化 imm
    end else if(w) begin
        op <= D[31:26];
        reg1 <= D[25:21];
        reg2 <= D[20:16];          
        imm <= D[15:0]; 
    end
end

endmodule
