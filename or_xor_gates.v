// Combined OR and XOR Gates Design Module
// File: or_xor_gates.v

module or_xor_gates (
    input wire a,          // First input
    input wire b,          // Second input
    output wire or_out,    // OR gate output
    output wire xor_out    // XOR gate output
);

// OR gate logic
assign or_out = a | b;

// XOR gate logic
assign xor_out = a ^ b;

endmodule