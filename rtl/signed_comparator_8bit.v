module signed_comparator_8bit(
    input wire [7:0] a,
    input wire [7:0] b,
    output wire is_a_ge_b
);
    wire [7:0] diff;

    wire one;
    assign one = 1'b1;
    
    full_adder_8bit twos_complement (
        .a(a),
        .b(~b),
        .cin(one),
        .s(diff)
    );

    assign is_a_ge_b = (~diff[7] & (a[7] ~^ b[7])) | (~a[7] & b[7]);
    
endmodule