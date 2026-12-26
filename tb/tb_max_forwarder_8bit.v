`timescale 1ns/1ps

module tb_max_forwarder_8bit;
    reg  signed [7:0] a, b;
    reg         [3:0] id_a, id_b;
    wire signed [7:0] max;
    wire        [3:0] id_max;

    reg  signed [7:0] expected_max;
    reg         [3:0] expected_id;
    integer           i;
    integer           errors;

    max_forwarder_8bit uut (
        .a(a),
        .b(b),
        .id_a(id_a),
        .id_b(id_b),
        .max(max),
        .id_max(id_max)
    );

    initial begin
        errors = 0;

        for (i = 0; i < 65536; i = i + 1) begin
            {a, b} = i;
            id_a   = i[3:0] ^ i[11:8];
            id_b   = ~id_a;
            #1;

            if (a >= b) begin
                expected_max = a;
                expected_id  = id_a;
            end else begin
                expected_max = b;
                expected_id  = id_b;
            end

            if ((max !== expected_max) || (id_max !== expected_id)) begin
                if (errors < 10) begin
                    $display("FAIL: a=%0d(id=%0d) b=%0d(id=%0d) | got=%0d(id=%0d) expected=%0d(id=%0d)",
                             a, id_a, b, id_b, max, id_max, expected_max, expected_id);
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