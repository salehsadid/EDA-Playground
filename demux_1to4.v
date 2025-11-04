// 1:4 Demultiplexer Design Module
// File: demux_1to4.v

module demux_1to4 (
    input wire data_in,        // Input data
    input wire [1:0] sel,      // 2-bit select signal
    output wire [3:0] data_out // 4-bit output data
);

// 1:4 DEMUX logic
assign data_out[0] = (sel == 2'b00) ? data_in : 1'b0;
assign data_out[1] = (sel == 2'b01) ? data_in : 1'b0;
assign data_out[2] = (sel == 2'b10) ? data_in : 1'b0;
assign data_out[3] = (sel == 2'b11) ? data_in : 1'b0;

endmodule