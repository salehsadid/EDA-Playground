// 4:1 Multiplexer Testbench
// File: mux_4to1_tb.v

module mux_4to1_tb;

// Declare testbench signals
reg [3:0] data_in;      // 4-bit input data (reg type for testbench)
reg [1:0] sel;          // 2-bit select signal (reg type for testbench)
wire data_out;          // Output signal (wire type)

// Instantiate the 4:1 MUX module
mux_4to1 uut (
    .data_in(data_in),
    .sel(sel),
    .data_out(data_out)
);

// Test stimulus
initial begin
    // Display header
    $display("Time\t Data_In\t Sel\t Out");
    $display("---------------------------");
    
    // Set input data pattern
    data_in = 4'b1010;  // data_in[3]=1, data_in[2]=0, data_in[1]=1, data_in[0]=0
    
    // Monitor changes
    $monitor("%0t\t %b\t %b\t %b", $time, data_in, sel, data_out);
    
    // Test all select combinations
    // Select input 0 (data_in[0])
    sel = 2'b00;
    #10;
    
    // Select input 1 (data_in[1])
    sel = 2'b01;
    #10;
    
    // Select input 2 (data_in[2])
    sel = 2'b10;
    #10;
    
    // Select input 3 (data_in[3])
    sel = 2'b11;
    #10;
    
    // Test with different input pattern
    $display("\nTesting with different input pattern:");
    data_in = 4'b0110;  // data_in[3]=0, data_in[2]=1, data_in[1]=1, data_in[0]=0
    
    // Test all select combinations again
    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;
    
    // End simulation
    $display("\n4:1 MUX Testbench completed successfully!");
    $finish;
end

// Optional: Generate VCD file for waveform viewing
initial begin
    $dumpfile("mux_4to1.vcd");
    $dumpvars(0, mux_4to1_tb);
end

endmodule