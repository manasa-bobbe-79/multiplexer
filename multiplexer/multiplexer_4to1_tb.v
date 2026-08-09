//====================================================
// Testbench for 4:1 Multiplexer
// File: multiplexer_4to1_tb.v
//====================================================

`timescale 1ns/1ps

module multiplexer_4to1_tb;

    reg i0;
    reg i1;
    reg i2;
    reg i3;
    reg s1;
    reg s0;

    wire y;

    integer errors;

    // Instantiate the DUT
    multiplexer_4to1 DUT (
        .i0(i0),
        .i1(i1),
        .i2(i2),
        .i3(i3),
        .s1(s1),
        .s0(s0),
        .y(y)
    );

    // Self-checking task
    task check_output;
        input expected;
        begin
            #1;

            if (y !== expected) begin
                $display("FAIL: Time=%0t S1=%b S0=%b I0=%b I1=%b I2=%b I3=%b Expected=%b Actual=%b",
                         $time, s1, s0, i0, i1, i2, i3, expected, y);
                errors = errors + 1;
            end
            else begin
                $display("PASS: Time=%0t S1=%b S0=%b Y=%b",
                         $time, s1, s0, y);
            end
        end
    endtask

    initial begin

        errors = 0;

        // Generate waveform
        $dumpfile("mux.vcd");
        $dumpvars(0, multiplexer_4to1_tb);

        $display("==============================================");
        $display("       4:1 MULTIPLEXER TESTBENCH");
        $display("==============================================");

        // Input pattern
        i0 = 1'b0;
        i1 = 1'b1;
        i2 = 1'b0;
        i3 = 1'b1;

        // Select I0
        s1 = 1'b0;
        s0 = 1'b0;
        check_output(i0);

        // Select I1
        s1 = 1'b0;
        s0 = 1'b1;
        check_output(i1);

        // Select I2
        s1 = 1'b1;
        s0 = 1'b0;
        check_output(i2);

        // Select I3
        s1 = 1'b1;
        s0 = 1'b1;
        check_output(i3);

        // Second input pattern
        i0 = 1'b1;
        i1 = 1'b0;
        i2 = 1'b1;
        i3 = 1'b0;

        // Select I0
        s1 = 1'b0;
        s0 = 1'b0;
        check_output(i0);

        // Select I1
        s1 = 1'b0;
        s0 = 1'b1;
        check_output(i1);

        // Select I2
        s1 = 1'b1;
        s0 = 1'b0;
        check_output(i2);

        // Select I3
        s1 = 1'b1;
        s0 = 1'b1;
        check_output(i3);

        // Final result
        $display("==============================================");

        if (errors == 0)
            $display("ALL TEST CASES PASSED!");
        else
            $display("TEST FAILED: %0d error(s)", errors);

        $display("==============================================");

        $finish;
    end

endmodule