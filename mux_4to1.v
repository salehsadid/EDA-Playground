// 4:1 Multiplexer Design Module
// File: mux_4to1.v

module mux_4to1 (
    input wire [3:0] data_in,  // 4-bit input data (data_in[3:0])
    input wire [1:0] sel,      // 2-bit select signal
    output wire data_out       // Output data
);

// 4:1 MUX logic using conditional operator
assign data_out = (sel == 2'b00) ? data_in[0] :
                  (sel == 2'b01) ? data_in[1] :
                  (sel == 2'b10) ? data_in[2] :
                  (sel == 2'b11) ? data_in[3] : 1'b0;

endmodule