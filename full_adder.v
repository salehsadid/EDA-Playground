// Full Adder Design Module
// File: full_adder.v

module full_adder (
    input wire a,      // First input bit
    input wire b,      // Second input bit
    input wire cin,    // Carry input
    output wire sum,   // Sum output
    output wire cout   // Carry output
);

// Full adder logic
assign sum = a ^ b ^ cin;           // Sum is XOR of all inputs
assign cout = (a & b) | (cin & (a ^ b));  // Carry out logic

endmodule