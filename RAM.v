
`timescale 1ns/10ps

module RAM (
    input wire clk,

    // Port A: Write
    input wire write_en,
    input wire [7:0] write_addr,
    input wire [31:0] write_data,

    // Port B: Read
    input wire read_en,
    input wire [7:0] read_addr,
    output wire [31:0] read_data
);

    ram_dp #(
        .DataWidth(32),
        .DataDepth(256),
        .AddrWidth(8),
        .MaskEnable(0),
        .InitFile(""),
        .InitValue(0),
        .InitCount(0),
        .VendorImpl(""),
        .VendorDebug(0)
    ) RAM_inst (
        .write_clk(clk),
        .write_en(write_en),
        .write_addr(write_addr),
        .write_data(write_data),
        .write_mask(32'h00000000),

        .read_clk(clk),
        .read_en(read_en),
        .read_addr(read_addr),
        .read_data(read_data)
    );

endmodule
