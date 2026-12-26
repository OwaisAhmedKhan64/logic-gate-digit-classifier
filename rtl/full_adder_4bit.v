module full_adder_4bit(
    input wire [3:0] a,
    input wire [3:0] b,
    input wire cin,
    output wire [3:0] s,
    output wire cout
);
    wire c;

    full_adder_2bit bits_1_to_0 (
        .a(a[1:0]),
        .b(b[1:0]),
        .cin(cin),
        .s(s[1:0]),
        .cout(c)
    );

    full_adder_2bit bits_3_to_2 (
        .a(a[3:2]),
        .b(b[3:2]),
        .cin(c),
        .s(s[3:2]),
        .cout(cout)
    );

endmodule