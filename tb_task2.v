
`timescale 1ns/10ps

module tb_task1;

    reg clk;

    // Write signals
    reg write_en;
    reg [7:0] write_addr;
    reg [31:0] write_data;

    // Read signals
    reg read_en;
    reg [7:0] read_addr;
    wire [31:0] read_data;

    // Expected data
    reg [31:0] expected_data;

    // Instantiate RAM
    RAM DUT (
        .clk(clk),
        .write_en(write_en),
        .write_addr(write_addr),
        .write_data(write_data),
        .read_en(read_en),
        .read_addr(read_addr),
        .read_data(read_data)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        // Initialize signals
        write_en = 0;
        write_addr = 0;
        write_data = 0;

        read_en = 0;
        read_addr = 0;
        expected_data = 0;

        // --------------------------------
        // TEST 1: WRITE ADDRESS 10
        // --------------------------------

        @(negedge clk);

        write_en = 1;
        write_addr = 8'd10;
        write_data = 32'h12345678;

        @(negedge clk);
        write_en = 0;

        // READ ADDRESS 10

        read_en = 1;
        read_addr = 8'd10;
        expected_data = 32'h12345678;

        @(posedge clk);
        #1;

        if (read_data === expected_data)
            $display("PASS: Address 10, Data = %h", read_data);
        else
            $display("FAIL: Address 10, Expected = %h, Received = %h",
                     expected_data, read_data);

        // --------------------------------
        // TEST 2: WRITE ADDRESS 20
        // --------------------------------

        @(negedge clk);

        read_en = 0;
        write_en = 1;
        write_addr = 8'd20;
        write_data = 32'hABCDEF12;

        @(negedge clk);
        write_en = 0;

        // READ ADDRESS 20

        read_en = 1;
        read_addr = 8'd20;
        expected_data = 32'hABCDEF12;

        @(posedge clk);
        #1;

        if (read_data === expected_data)
            $display("PASS: Address 20, Data = %h", read_data);
        else
            $display("FAIL: Address 20, Expected = %h, Received = %h",
                     expected_data, read_data);

        // Finish simulation

        @(negedge clk);
        read_en = 0;

        $display("Basic RAM Test Completed");

        #10;
        $finish;

    end

endmodule
