// 1:4 Demultiplexer Testbench
// File: demux_1to4_tb.v

module demux_1to4_tb;

// Declare testbench signals
reg data_in;            // Input data (reg type for testbench)
reg [1:0] sel;          // 2-bit select signal (reg type for testbench)
wire [3:0] data_out;    // 4-bit output data (wire type)

// Instantiate the 1:4 DEMUX module
demux_1to4 uut (
    .data_in(data_in),
    .sel(sel),
    .data_out(data_out)
);

// Test stimulus
initial begin
    // Display header
    $display("Time\t Data_In\t Sel\t Data_Out[3:0]");
    $display("---------------------------------------");
    
    // Monitor changes
    $monitor("%0t\t %b\t %b\t %b", $time, data_in, sel, data_out);
    
    // Test with data_in = 1
    $display("Testing with data_in = 1:");
    data_in = 1;
    
    // Route to output 0
    sel = 2'b00;
    #10;
    
    // Route to output 1
    sel = 2'b01;
    #10;
    
    // Route to output 2
    sel = 2'b10;
    #10;
    
    // Route to output 3
    sel = 2'b11;
    #10;
    
    // Test with data_in = 0
    $display("\nTesting with data_in = 0:");
    data_in = 0;
    
    // Route to output 0
    sel = 2'b00;
    #10;
    
    // Route to output 1
    sel = 2'b01;
    #10;
    
    // Route to output 2
    sel = 2'b10;
    #10;
    
    // Route to output 3
    sel = 2'b11;
    #10;
    
    // End simulation
    $display("\n1:4 DEMUX Testbench completed successfully!");
    $finish;
end

// Optional: Generate VCD file for waveform viewing
initial begin
    $dumpfile("demux_1to4.vcd");
    $dumpvars(0, demux_1to4_tb);
end

endmodule