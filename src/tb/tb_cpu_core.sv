`timescale 1ns/1ps

module cpu_tb;

    logic clk;
    logic rst;

    cpu dut (
        .clk (clk),
        .rst (rst)
    );

    // Clock period = 10 ns
    initial clk = 0;
    always #5 clk = ~clk;

    // Display pipeline signals after each falling edge.
    always @(negedge clk) begin
        #1;
        $display("time=%0t rst=%b PCF=%h InstrD=%h RegWriteD=%b RegWriteE=%b RegWriteM=%b RegWriteW=%b RdW=%0d ResultW=%h StallF=%b",
            $time, rst, dut.PCF, dut.InstrD,
            dut.RegWriteD, dut.RegWriteE, dut.RegWriteM, dut.RegWriteW,
            dut.RdW, dut.ResultW, dut.StallF);
    end

    initial begin
        rst = 1;

        // Hold reset across two rising edges.
        repeat (2) @(posedge clk);

        // Release reset away from a rising edge.
        @(negedge clk);
        rst = 0;

        // Allow time for instructions to reach writeback.
        repeat (10) @(negedge clk);
        #1;

        $display("");
        $display("Final register values:");
        $display("x1 = %h", dut.register_file.memory_array[1]);
        $display("x2 = %h", dut.register_file.memory_array[2]);
        $display("x3 = %h", dut.register_file.memory_array[3]);

        if (dut.register_file.memory_array[1] !== 32'd5)
            $fatal(1, "FAIL: x1 expected 5");

        if (dut.register_file.memory_array[2] !== 32'd7)
            $fatal(1, "FAIL: x2 expected 7");

        if (dut.register_file.memory_array[3] !== 32'd12)
            $fatal(1, "FAIL: x3 expected 12");

        $display("PASS: basic CPU test passed");
        $finish;
    end

endmodule
