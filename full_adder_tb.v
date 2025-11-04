// Full Adder Testbench
// File: full_adder_tb.v

module full_adder_tb;

// Declare testbench signals
reg a, b, cin;          // Input signals (reg type for testbench)
wire sum, cout;         // Output signals (wire type)

// Instantiate the full adder module
full_adder uut (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

// Test stimulus
initial begin
    // Display header
    $display("Time\t a\t b\t Cin\t Sum\t Cout");
    $display("--------------------------------------");
    
    // Monitor changes
    $monitor("%0t\t %b\t %b\t %b\t %b\t %b", $time, a, b, cin, sum, cout);
    
    // Apply test vectors - all 8 combinations
    // Test case 1: a=0, b=0, cin=0
    a = 0; b = 0; cin = 0;
    #10;
    
    // Test case 2: a=0, b=0, cin=1
    a = 0; b = 0; cin = 1;
    #10;
    
    // Test case 3: a=0, b=1, cin=0
    a = 0; b = 1; cin = 0;
    #10;
    
    // Test case 4: a=0, b=1, cin=1
    a = 0; b = 1; cin = 1;
    #10;
    
    // Test case 5: a=1, b=0, cin=0
    a = 1; b = 0; cin = 0;
    #10;
    
    // Test case 6: a=1, b=0, cin=1
    a = 1; b = 0; cin = 1;
    #10;
    
    // Test case 7: a=1, b=1, cin=0
    a = 1; b = 1; cin = 0;
    #10;
    
    // Test case 8: a=1, b=1, cin=1
    a = 1; b = 1; cin = 1;
    #10;
    
    // End simulation
    $display("\nFull Adder Testbench completed successfully!");
    $finish;
end

// Optional: Generate VCD file for waveform viewing
initial begin
    $dumpfile("full_adder.vcd");
    $dumpvars(0, full_adder_tb);
end

endmodule