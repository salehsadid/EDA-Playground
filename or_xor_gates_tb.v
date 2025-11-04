// Combined OR and XOR Gates Testbench
// File: or_xor_gates_tb.v

module or_xor_gates_tb;

// Declare testbench signals
reg a, b;                   // Input signals (reg type for testbench)
wire or_out, xor_out;       // Output signals (wire type)

// Instantiate the combined OR and XOR gates module
or_xor_gates uut (
    .a(a),
    .b(b),
    .or_out(or_out),
    .xor_out(xor_out)
);

// Test stimulus
initial begin
    // Display header
    $display("Time\t a\t b\t OR\t XOR");
    $display("---------------------------");
    
    // Monitor changes
    $monitor("%0t\t %b\t %b\t %b\t %b", $time, a, b, or_out, xor_out);
    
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
    $display("\nCombined OR and XOR Gates Testbench completed successfully!");
    $display("OR Gate Truth Table: 0|0=0, 0|1=1, 1|0=1, 1|1=1");
    $display("XOR Gate Truth Table: 0^0=0, 0^1=1, 1^0=1, 1^1=0");
    $finish;
end

// Optional: Generate VCD file for waveform viewing
initial begin
    $dumpfile("or_xor_gates.vcd");
    $dumpvars(0, or_xor_gates_tb);
end

endmodule