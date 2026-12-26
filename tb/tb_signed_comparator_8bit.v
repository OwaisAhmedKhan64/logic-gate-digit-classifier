`timescale 1ns/1ps

module tb_signed_comparator_8bit;
    reg signed [7:0] a, b;
    wire             is_a_ge_b;

    reg              expected;
    integer          i;
    integer          errors;

    signed_comparator_8bit uut (
        .a(a),
        .b(b),
        .is_a_ge_b(is_a_ge_b)
    );

    initial begin
        errors = 0;

        for (i = 0; i < 65536; i = i + 1) begin
            {a, b} = i;
            #1;
            expected = (a >= b);

            if (is_a_ge_b !== expected) begin
                if (errors < 10) begin
                    $display("FAIL: a=%0d b=%0d | got=%b expected=%b",
                             a, b, is_a_ge_b, expected);
                end
                errors = errors + 1;
            end
        end

        if (errors == 0) begin
            $display("PASS: All 65,536 test cases passed with 0 errors!");
        end else begin
            $display("FAIL: Total errors = %0d / 65536", errors);
        end

        $finish;
    end
endmodule