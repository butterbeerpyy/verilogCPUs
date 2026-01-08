module RF(
    input clk,reset,
    input [4:0] R_Reg2,
    input [4:0] R_Reg1,
    input w,
    input [31:0] W_data,
    input [4:0] W_Reg,
    output reg [31:0] R_data1,
    output reg [31:0] R_data2
);

reg [31:0] registers [31:0];

integer i;
initial begin
    for (i = 0; i < 32; i = i + 1) begin
        registers[i] = 32'b0;
    end
end

always @* begin
    R_data1 = registers[R_Reg1];  
    R_data2 = registers[R_Reg2];  
end

always @(posedge clk or posedge reset) begin
    if (reset) begin
        for (i = 0; i < 32; i = i + 1) begin
            registers[i] <= 32'b0;
        end
    end else if (w && W_Reg != 0) begin
        registers[W_Reg] <= W_data; 
    end
end

endmodule
