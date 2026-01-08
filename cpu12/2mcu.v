module MCU2(
	input [5:0] OPcode,
	input clk,reset,
	output reg IorD,
	output reg IRWr,
	output reg PCWr,
	output reg PCWrCond,
	output reg RegDst,
	output reg RegWr,
	output reg ALUSrcA,
	output reg [1:0] PCSrc,
	output reg MemWr,
	output reg MemRd,
	output reg MemtoReg,
	output reg [1:0] ALUSrcB,
	output reg [1:0] ALUOp
);

localparam IF = 3'b000, // Instruction Fetch
    	ID = 3'b001, // Instruction Decode
    	EX = 3'b010,  // Execute
    	MEM = 3'b011, // Memory Access
    	WB = 3'b100;// Write Back

reg [2:0] state, next_state;

always @(posedge clk or posedge reset) begin
    if (reset) 
        state <= IF;
    else 
        state <= next_state;
end

always @(*) begin
    case(state)
        IF: next_state = ID; 
        ID: next_state = EX; 
        EX: begin
            case (OPcode)
                6'b000000: next_state = MEM; //R
                6'b100011: next_state = MEM; //lw
                6'b101011: next_state = MEM; //sw
                6'b000100: next_state = IF;  //beq
                6'b000010: next_state = IF;  //j
                default: next_state = IF;
            endcase
        end
        MEM: begin
            case (OPcode)
                6'b100011: next_state = WB; //lw
                6'b101011: next_state = IF; //sw
                default: next_state = IF;
            endcase
        end
        WB: next_state = IF;  
        default: next_state = IF;
    endcase
end

always @(*) begin
    {IorD, IRWr, PCWr, PCWrCond, RegDst, RegWr, ALUSrcA, PCSrc, MemWr, MemRd, MemtoReg, ALUSrcB, ALUOp} = 0;
    case(state)
        IF: begin
            MemRd = 1;
            ALUSrcA = 0;
            ALUSrcB = 2'b01;
            ALUOp = 2'b00;
            PCWr = 1;  
            IRWr = 1;    
            IorD = 0;   
            PCSrc = 2'b00;      
        end
        ID: begin
            ALUSrcA = 0;  
            ALUSrcB = 2'b11;   
            ALUOp = 2'b00;  
        end
        EX: begin
            case (OPcode)
                6'b000000: begin //R
                    ALUSrcA = 1;  
                    ALUSrcB = 2'b00;   
                    ALUOp = 2'b10; 
                end
                6'b100011, 6'b101011: begin //lw, sw
                    ALUSrcA = 1;  
                    ALUSrcB = 2'b10;   
                    ALUOp = 2'b00;
                end
                6'b000100: begin //beq
                    ALUSrcA = 1;  
                    ALUSrcB = 2'b00;   
                    ALUOp = 2'b01;
                    PCWrCond = 1;
                    PCSrc = 2'b01; 
                end    
                6'b000010: begin //j
                    PCWr = 1;
                    PCSrc = 2'b10;
                end    
            endcase        
        end
        MEM: begin
            case (OPcode)
                6'b000000: begin //R
                    RegDst = 1;
                    RegWr = 1;
                    MemtoReg = 0;
                end
                6'b100011: begin //lw
                    MemRd = 1;
                    IorD = 1;
                end
                6'b101011: begin //sw
                    MemWr = 1;
                    IorD = 1;
                end
            endcase        
        end
        WB: begin
            RegDst = 1;
            RegWr = 1;      
            MemtoReg = 1;     
        end
    endcase
end

endmodule

