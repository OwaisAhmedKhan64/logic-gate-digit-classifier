`timescale 1ns/1ps

module tb_mux_2to1_8bit;
    reg  [7:0] d1, d0;
    reg        s;
    wire [7:0] y;

    reg  [7:0] expected;
    integer    i;
    integer    errors;

    mux_2to1_8bit uut (
        .d1(d1),
        .d0(d0),
        .s(s),
        .y(y)
    );

    initial begin
        errors = 0;

        for (i = 0; i < 131072; i = i + 1) begin
            {d1, d0, s} = i;
            #1;
            expected = s ? d1 : d0;

            if (y !== expected) begin
                if (errors < 10) begin
                    $display("FAIL: d1=%b d0=%b s=%b | got=%b expected=%b",
                             d1, d0, s, y, expected);
                end
                errors = errors + 1;
            end
        end

        if (errors == 0) begin
            $display("PASS: All 131,072 test cases passed with 0 errors!");
        end else begin
            $display("FAIL: Total errors = %0d / 131072", errors);
        end

        $finish;
    end
endmodule