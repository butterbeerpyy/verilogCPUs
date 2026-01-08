module MEM2(
	input [31:0] Addr,W_data,
	input R,W,
	output reg [31:0] R_data
);

reg [31:0] mem[0:65535];

integer i;
initial begin
    for (i = 0; i < 65536; i = i + 1) begin
        mem[i] = 32'b0;
    end
end

initial begin
	$readmemb("test1.txt", mem);
end

always @(*) begin
	if (W) begin
        	mem[Addr>>2] <= W_data; 
	end
end

always @(*) begin
	if (R) begin
        	R_data = mem[Addr>>2]; 
	end else begin
		R_data = 32'b0; 
	end
end

endmodule
