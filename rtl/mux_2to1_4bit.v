module mux_2to1_4bit(
    input wire [3:0] d0,
    input wire [3:0] d1,
    input wire s,
    output wire [3:0] y
);
    mux_2to1_2bit y_3to2 (
        .d1(d1[3:2]),
        .d0(d0[3:2]),
        .s(s),
        .y(y[3:2])
    );

    mux_2to1_2bit y_1to0 (
        .d1(d1[1:0]),
        .d0(d0[1:0]),
        .s(s),
        .y(y[1:0])
    );

endmodule