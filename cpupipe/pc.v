`timescale 1ns / 1ps
module pc
(
    input wire clk,
    input wire reset,
    input wire [31:0] PC_i,
    input wire PC_Hold,
    output reg [31:0] PC_o
);

initial begin
    PC_o <= 32'h00000000;
end

always @(posedge clk or posedge reset) begin
    if (reset) begin
        PC_o <= 32'h00000000;
    end
    else begin
        if (!PC_Hold) PC_o <= PC_i;
    end
end

endmodule
