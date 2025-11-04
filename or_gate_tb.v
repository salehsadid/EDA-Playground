// OR Gate Testbench
// File: or_gate_tb.v

module or_gate_tb;

// Declare testbench signals
reg a, b;           // Input signals (reg type for testbench)
wire y;             // Output signal (wire type)

// Instantiate the OR gate module
or_gate uut (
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
    $display("\nOR Gate Testbench completed successfully!");
    $finish;
end

// Optional: Generate VCD file for waveform viewing
initial begin
    $dumpfile("or_gate.vcd");
    $dumpvars(0, or_gate_tb);
end

endmodule