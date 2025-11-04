// OR Gate Design Module
// File: or_gate.v

module or_gate (
    input wire a,      // First input
    input wire b,      // Second input
    output wire y      // Output
);

// OR gate logic
assign y = a | b;

endmodule