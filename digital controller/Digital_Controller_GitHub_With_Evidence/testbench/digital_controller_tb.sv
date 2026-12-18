`timescale 1ns/1ps
module digital_controller_tb;
    logic reset, enable, input_a, input_b;
    wire output_y;
    integer i, pass_count, fail_count;
    logic expected;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    initial begin
        pass_count = 0;
        fail_count = 0;
        $display("RESET ENABLE A B | OUTPUT | EXPECTED");
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #10;
            expected = (~reset) & enable & input_a & input_b;
            $display("%b     %b      %b %b |   %b    |    %b",
                     reset, enable, input_a, input_b, output_y, expected);
            if (output_y !== expected) begin
                fail_count = fail_count + 1;
                $error("FAIL: test case %0d", i);
            end else begin
                pass_count = pass_count + 1;
                $display("TEST PASSED at case %0d", i);
            end
        end
        $display("SUMMARY: %0d passed, %0d failed", pass_count, fail_count);
        if (fail_count == 0) $display("RESULT: ALL TESTS PASSED");
        else $fatal(1, "One or more tests failed");
        $finish;
    end
endmodule
