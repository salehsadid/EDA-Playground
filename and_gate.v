// AND Gate Design Module
// File: and_gate.v

module and_gate (
    input wire a,      // First input
    input wire b,      // Second input
    output wire y      // Output
);

// AND gate logic
assign y = a & b;

endmodule