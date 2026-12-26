module mux_2to1_8bit(
    input wire [7:0] d0,
    input wire [7:0] d1,
    input wire s,
    output wire [7:0] y
);
    mux_2to1_4bit y_7to4 (
        .d1(d1[7:4]),
        .d0(d0[7:4]),
        .s(s),
        .y(y[7:4])
    );

    mux_2to1_4bit y_3to0 (
        .d1(d1[3:0]),
        .d0(d0[3:0]),
        .s(s),
        .y(y[3:0])
    );

endmodule