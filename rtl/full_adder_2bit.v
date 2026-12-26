module full_adder_2bit(
    input wire [1:0] a,
    input wire [1:0] b,
    input wire cin,
    output wire [1:0] s,
    output wire cout
);
    wire c;

    full_adder_1bit bit0 (
        .a(a[0]),
        .b(b[0]),
        .cin(cin),
        .s(s[0]),
        .cout(c)
    );

    full_adder_1bit bit1 (
        .a(a[1]),
        .b(b[1]),
        .cin(c),
        .s(s[1]),
        .cout(cout)
    );

endmodule