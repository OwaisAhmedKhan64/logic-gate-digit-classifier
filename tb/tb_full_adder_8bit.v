`timescale 1ns/1ps

module tb_full_adder_8bit;
    reg  [7:0] a;
    reg  [7:0] b;
    reg        cin;
    wire [7:0] s;
    wire       cout;

    reg  [8:0] expected;
    integer    ai, bi, ci;
    integer    errors;

    full_adder_8bit uut (
        .a(a),
        .b(b),
        .cin(cin),
        .s(s),
        .cout(cout)
    );

    initial begin
        errors = 0;

        for (ai = 0; ai < 256; ai = ai + 1) begin
            for (bi = 0; bi < 256; bi = bi + 1) begin
                for (ci = 0; ci < 2; ci = ci + 1) begin
                    a   = ai;
                    b   = bi;
                    cin = ci;
                    #1;

                    expected = a + b + cin;

                    if ({cout, s} !== expected) begin
                        if (errors < 10) begin
                            $display("FAIL: a=%0d b=%0d cin=%b | got=%b_%b expected=%b_%b",
                                     a, b, cin, cout, s, expected[8], expected[7:0]);
                        end
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0) begin
            $display("PASS: All 131072 combinations matched with 0 errors.");
        end else begin
            $display("FAILED: %0d out of 131072 combinations failed.", errors);
        end

        $finish;
    end
endmodule