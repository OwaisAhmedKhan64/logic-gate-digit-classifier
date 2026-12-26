module full_adder_tree_8_8bit(
    input wire [7:0] a,
    input wire [7:0] b,
    input wire [7:0] c,
    input wire [7:0] d,
    input wire [7:0] e,
    input wire [7:0] f,
    input wire [7:0] g,
    input wire [7:0] h,
    output wire [7:0] s
);
    wire [7:0] sum_ab;
    wire [7:0] sum_cd;
    wire [7:0] sum_ef;
    wire [7:0] sum_gh;
    wire [7:0] sum_abcd;
    wire [7:0] sum_efgh;
    wire zero;
    assign zero = 1'b0;

    full_adder_8bit add_ab (
        .a(a),
        .b(b),
        .cin(zero),
        .s(sum_ab)
    );

    full_adder_8bit add_cd (
        .a(c),
        .b(d),
        .cin(zero),
        .s(sum_cd)
    );

    full_adder_8bit add_ef (
        .a(e),
        .b(f),
        .cin(zero),
        .s(sum_ef)
    );

    full_adder_8bit add_gh (
        .a(g),
        .b(h),
        .cin(zero),
        .s(sum_gh)
    );

    full_adder_8bit add_abcd (
        .a(sum_ab),
        .b(sum_cd),
        .cin(zero),
        .s(sum_abcd)
    );

    full_adder_8bit add_efgh (
        .a(sum_ef),
        .b(sum_gh),
        .cin(zero),
        .s(sum_efgh)
    );

    full_adder_8bit add (
        .a(sum_abcd),
        .b(sum_efgh),
        .cin(zero),
        .s(s)
    );

endmodule