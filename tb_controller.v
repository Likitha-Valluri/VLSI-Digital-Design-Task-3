
`timescale 1ns/1ps

module testbench;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire y;

    integer pass_count;
    integer fail_count;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .y(y)
    );

    // Apply one test vector, wait for combinational settling,
    // then compare the observed output with the reference output.
    task check_case;
        input integer case_number;
        input reg r;
        input reg en;
        input reg a;
        input reg b;
        input reg expected;
        begin
            reset   = r;
            enable  = en;
            input_a = a;
            input_b = b;

            #10;

            if (y !== expected) begin
                $display("Case %0d | reset=%b enable=%b A=%b B=%b | expected=%b observed=%b | FAIL",
                         case_number, reset, enable, input_a, input_b, expected, y);
                fail_count = fail_count + 1;
            end
            else begin
                $display("Case %0d | reset=%b enable=%b A=%b B=%b | expected=%b observed=%b | PASS",
                         case_number, reset, enable, input_a, input_b, expected, y);
                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin
        pass_count = 0;
        fail_count = 0;

        $dumpfile("task3.vcd");
        $dumpvars(0, testbench);

      $display("================================================================");
        check_case( 1, 0, 0, 0, 0, 0);
        check_case( 2, 0, 0, 0, 1, 0);
        check_case( 3, 0, 0, 1, 0, 0);
        check_case( 4, 0, 0, 1, 1, 0);
        check_case( 5, 0, 1, 0, 0, 0);
        check_case( 6, 0, 1, 0, 1, 0);
        check_case( 7, 0, 1, 1, 0, 0);
        check_case( 8, 0, 1, 1, 1, 1);
        check_case( 9, 1, 0, 0, 0, 0);
        check_case(10, 1, 0, 0, 1, 0);
        check_case(11, 1, 0, 1, 0, 0);
        check_case(12, 1, 0, 1, 1, 0);
        check_case(13, 1, 1, 0, 0, 0);
        check_case(14, 1, 1, 0, 1, 0);
        check_case(15, 1, 1, 1, 0, 0);
        check_case(16, 1, 1, 1, 1, 0);

      $display("-----------------------------------------------------------------");
        // Missing-input simulation: input_a is unknown (x).
        // This is a synthetic simulation condition, not a CSV row.
        check_case(17, 0, 1, 1'bx, 1, 1'bx);

        // Constraint-violation simulation: input_a is high impedance (z).
        // The normal input constraint is binary 0 or 1.
        check_case(18, 0, 1, 1'bz, 1, 1'bx);

      $display("-----------------------------------------------------------------");
        $display("SIMULATION SUMMARY");
        $display("Total cases : %0d", pass_count + fail_count);
        $display("Passed      : %0d", pass_count);
        $display("Failed      : %0d", fail_count);

        if (fail_count == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TESTS FAILED - REVIEW THE FAILING CASES");

      $display("                                             ");
        $finish;
    end
endmodule
