module half_adder (
    input logic A,
    input logic B,
    output logic Sum,
    output logic Carry
);

    // Sum = A XOR B
    assign Sum = A ^ B;
    
    // Carry = A AND B
    assign Carry = A & B;

endmodule