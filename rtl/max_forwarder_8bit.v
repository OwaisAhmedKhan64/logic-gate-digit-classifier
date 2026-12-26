module max_forwarder_8bit(
    input wire [7:0] a,
    input wire [7:0] b,
    input wire [3:0] id_a,
    input wire [3:0] id_b,
    output wire [7:0] max,
    output wire [3:0] id_max
);
    wire select;

    signed_comparator_8bit compare (
        .a(a),
        .b(b),
        .is_a_ge_b(select)
    );

    mux_2to1_8bit maximum (
        .d1(a),
        .d0(b),
        .s(select),
        .y(max)
    );

    mux_2to1_4bit id_maximum (
        .d1(id_a),
        .d0(id_b),
        .s(select),
        .y(id_max)
    );

endmodule