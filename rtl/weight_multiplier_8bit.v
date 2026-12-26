module weight_multiplier_8bit(
    input wire s,
    input wire [3:0] w,
    output wire [7:0] p
);
    wire [3:0] s_mask;
    wire [3:0] p4;

    assign s_mask = {4{s}};
    assign p4 = w & s_mask;
    assign p = {{4{p4[3]}}, p4};

endmodule