
`timescale 1ns/10ps

module test_RAM_generic;

    // Clock
    reg clk;

    // Write port (Port A)
    reg write_en;
    reg [7:0] write_addr;
    reg [31:0] write_data;

    // Read port (Port B)
    reg read_en;
    reg [7:0] read_addr;
    wire [31:0] read_data;

    integer i;
    integer error_count;
    reg [31:0] expected_data;

    // DUT: Design Under Test
    RAM DUT (
        .clk(clk),
        .write_en(write_en),
        .write_addr(write_addr),
        .write_data(write_data),
        .read_en(read_en),
        .read_addr(read_addr),
        .read_data(read_data)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        // Initialize signals
        write_en = 0;
        write_addr = 0;
        write_data = 0;

        read_en = 0;
        read_addr = 0;

        error_count = 0;

        // --------------------------------
        // STEP 1: WRITE DATA INTO ALL 256 LOCATIONS
        // --------------------------------

        $display("--------------------------------");
        $display("STARTING RAM WRITE TEST");
        $display("--------------------------------");

        for (i = 0; i < 256; i = i + 1) begin

            @(negedge clk);

            write_en = 1;
            write_addr = i;
            write_data = i;

        end

        @(negedge clk);
        write_en = 0;

        // --------------------------------
        // STEP 2: READ AND VERIFY ALL LOCATIONS
        // --------------------------------

        $display("--------------------------------");
        $display("STARTING RAM READ TEST");
        $display("--------------------------------");

        for (i = 0; i < 256; i = i + 1) begin

            @(negedge clk);

            read_en = 1;
            read_addr = i;

            expected_data = i;

            @(posedge clk);
            #1;

            if (read_data !== expected_data) begin

                $display("FAIL: Address=%0d Expected=%h Received=%h",
                         i, expected_data, read_data);

                error_count = error_count + 1;

            end
            else begin

                $display("PASS: Address=%0d Data=%h",
                         i, read_data);

            end

        end

        @(negedge clk);
        read_en = 0;

        // --------------------------------
        // STEP 3: FINAL RESULT
        // --------------------------------

        $display("--------------------------------");
        $display("RAM TEST COMPLETED");
        $display("Total Locations Tested = 256");
        $display("Total Errors = %0d", error_count);

        if (error_count == 0)
            $display("OVERALL RESULT: PASS");
        else
            $display("OVERALL RESULT: FAIL");

        $display("--------------------------------");

        #10;
        $finish;

    end

endmodule
