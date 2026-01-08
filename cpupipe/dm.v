`timescale 1ns / 1ps
module datamem
(
    input wire clk,
    input wire reset,
    input wire [31:0] addr,
    input wire [31:0] WriteData,
    input wire MemRead,
    input wire MemWrite,
    output wire [31:0] ReadData
);

parameter MEM_SIZE = 512;
wire [29:0] word_addr;

reg [31:0] data [MEM_SIZE - 1:0];

assign word_addr = addr[31:2];
assign ReadData = MemRead == 0 ? 0 :
                    word_addr < MEM_SIZE ? data[word_addr] :
                    0;


integer j;
initial begin
    for (j = 0; j < MEM_SIZE; j = j + 1) begin
        data[j] <= 0;
    end
end

integer i;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        for (i = 0; i < MEM_SIZE; i = i + 1) begin
            data[i] <= 0;
        end
    end
    else begin
        if (MemWrite) begin
            if (word_addr < MEM_SIZE) begin
                data[word_addr] <= WriteData;
            end
        end
    end
end

endmodule
