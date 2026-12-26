module mux_2to1_2bit(
    input wire [1:0] d0,
    input wire [1:0] d1,
    input wire s,
    output wire [1:0] y
);
    mux_2to1_1bit y_1 (
        .d1(d1[1]),
        .d0(d0[1]),
        .s(s),
        .y(y[1])
    );

    mux_2to1_1bit mux_0 (
        .d1(d1[0]),
        .d0(d0[0]),
        .s(s),
        .y(y[0])
    );

endmodule