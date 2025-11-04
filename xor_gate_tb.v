// XOR Gate Testbench
// File: xor_gate_tb.v

module xor_gate_tb;

// Declare testbench signals
reg a, b;           // Input signals (reg type for testbench)
wire y;             // Output signal (wire type)

// Instantiate the XOR gate module
xor_gate uut (
    .a(a),
    .b(b),
    .y(y)
);

// Test stimulus
initial begin
    // Display header
    $display("Time\t a\t b\t y");
    $display("--------------------");
    
    // Monitor changes
    $monitor("%0t\t %b\t %b\t %b", $time, a, b, y);
    
    // Apply test vectors
    // Test case 1: a=0, b=0
    a = 0; b = 0;
    #10;
    
    // Test case 2: a=0, b=1
    a = 0; b = 1;
    #10;
    
    // Test case 3: a=1, b=0
    a = 1; b = 0;
    #10;
    
    // Test case 4: a=1, b=1
    a = 1; b = 1;
    #10;
    
    // End simulation
    $display("\nXOR Gate Testbench completed successfully!");
    $finish;
end

// Optional: Generate VCD file for waveform viewing
initial begin
    $dumpfile("xor_gate.vcd");
    $dumpvars(0, xor_gate_tb);
end

endmodule