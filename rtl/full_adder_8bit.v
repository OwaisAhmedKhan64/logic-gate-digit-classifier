module full_adder_8bit(
    input wire [7:0] a,
    input wire [7:0] b,
    input wire cin,
    output wire [7:0] s,
    output wire cout
);
    wire c;

    full_adder_4bit bits_3_to_0 (
        .a(a[3:0]),
        .b(b[3:0]),
        .cin(cin),
        .s(s[3:0]),
        .cout(c)
    );

    full_adder_4bit bits_7_to_4 (
        .a(a[7:4]),
        .b(b[7:4]),
        .cin(c),
        .s(s[7:4]),
        .cout(cout)
    );

endmodule