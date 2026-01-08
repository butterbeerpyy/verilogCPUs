module IM(
    input  [31:0] Addr,
    output reg [31:0] Inst
);

reg [31:0]mem[0:65535];

always @(*) begin
    Inst = mem[Addr >> 2];
end

initial begin
    $readmemb("test0.txt", mem);
end

endmodule 

