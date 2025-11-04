// Half Adder Testbench
// File: half_adder_tb.v

module half_adder_tb;

// Declare testbench signals
reg a, b;               // Input signals (reg type for testbench)
wire sum, carry;        // Output signals (wire type)

// Instantiate the half adder module
half_adder uut (
    .a(a),
    .b(b),
    .sum(sum),
    .carry(carry)
);

// Test stimulus
initial begin
    // Display header
    $display("Time\t a\t b\t Sum\t Carry");
    $display("--------------------------------");
    
    // Monitor changes
    $monitor("%0t\t %b\t %b\t %b\t %b", $time, a, b, sum, carry);
    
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
    $display("\nHalf Adder Testbench completed successfully!");
    $display("Truth Table: 0+0=00, 0+1=01, 1+0=01, 1+1=10");
    $finish;
end

// Optional: Generate VCD file for waveform viewing
initial begin
    $dumpfile("half_adder.vcd");
    $dumpvars(0, half_adder_tb);
end

endmodule