// XOR Gate Design Module
// File: xor_gate.v

module xor_gate (
    input wire a,      // First input
    input wire b,      // Second input
    output wire y      // Output
);

// XOR gate logic
assign y = a ^ b;

endmodule