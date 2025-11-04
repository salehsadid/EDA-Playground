// Half Adder Design Module
// File: half_adder.v

module half_adder (
    input wire a,      // First input bit
    input wire b,      // Second input bit
    output wire sum,   // Sum output
    output wire carry  // Carry output
);
 
// Half adder logic
assign sum = a ^ b;    // Sum is XOR of inputs
assign carry = a & b;  // Carry is AND of inputs

endmodule