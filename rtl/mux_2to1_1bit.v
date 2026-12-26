module mux_2to1_1bit(
    input wire d0,
    input wire d1,
    input wire s,
    output wire y
);
    assign y = (d1 & s) | (d0 & ~s);

endmodule