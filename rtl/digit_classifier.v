module digit_classifier (
    input  wire        clk,
    input  wire        rst,
    input  wire        start,
    input  wire [63:0] x_flat,
    output reg  [3:0]  y,
    output reg         done
);
    localparam S_IDLE     = 2'd0;
    localparam S_PREFETCH = 2'd1;
    localparam S_CALC     = 2'd2;
    localparam S_COMPARE  = 2'd3;

    reg  [1:0]  state;
    reg  [63:0] img_reg;
    reg  [3:0]  digit_idx;
    reg  [2:0]  row_idx;
    reg  [7:0]  acc;
    reg  [7:0]  best_score;
    reg  [3:0]  best_id;

    reg  [3:0] rom_digit;
    reg  [2:0] rom_row;

    always @(*) begin
        if (state == S_CALC) begin
            rom_digit = digit_idx;
            rom_row   = (row_idx < 3'd7) ? (row_idx + 3'd1) : 3'd7;
        end else begin
            rom_digit = digit_idx;
            rom_row   = 3'd0;
        end
    end

    wire [3:0] w0, w1, w2, w3, w4, w5, w6, w7;
    wire [7:0] bias;

    weight_rom rom (
        .clk(clk),
        .digit(rom_digit),
        .row(rom_row),
        .w0(w0), .w1(w1), .w2(w2), .w3(w3),
        .w4(w4), .w5(w5), .w6(w6), .w7(w7),
        .bias(bias)
    );

    reg [7:0] row_pixels;
    always @(*) begin
        case (row_idx)
            3'd0: row_pixels = img_reg[63:56];
            3'd1: row_pixels = img_reg[55:48];
            3'd2: row_pixels = img_reg[47:40];
            3'd3: row_pixels = img_reg[39:32];
            3'd4: row_pixels = img_reg[31:24];
            3'd5: row_pixels = img_reg[23:16];
            3'd6: row_pixels = img_reg[15:8];
            3'd7: row_pixels = img_reg[7:0];
        endcase
    end

    wire [7:0] p0, p1, p2, p3, p4, p5, p6, p7;
    weight_multiplier_8bit wm0 (.s(row_pixels[7]), .w(w0), .p(p0));
    weight_multiplier_8bit wm1 (.s(row_pixels[6]), .w(w1), .p(p1));
    weight_multiplier_8bit wm2 (.s(row_pixels[5]), .w(w2), .p(p2));
    weight_multiplier_8bit wm3 (.s(row_pixels[4]), .w(w3), .p(p3));
    weight_multiplier_8bit wm4 (.s(row_pixels[3]), .w(w4), .p(p4));
    weight_multiplier_8bit wm5 (.s(row_pixels[2]), .w(w5), .p(p5));
    weight_multiplier_8bit wm6 (.s(row_pixels[1]), .w(w6), .p(p6));
    weight_multiplier_8bit wm7 (.s(row_pixels[0]), .w(w7), .p(p7));

    wire [7:0] row_sum;
    full_adder_tree_8_8bit row_tree (
        .a(p0), .b(p1), .c(p2), .d(p3),
        .e(p4), .f(p5), .g(p6), .h(p7),
        .s(row_sum)
    );

    wire [7:0] next_acc;
    full_adder_8bit acc_adder (
        .a(acc),
        .b(row_sum),
        .cin(1'b0),
        .s(next_acc),
        .cout()
    );

    wire [7:0] digit_score;
    full_adder_8bit bias_adder (
        .a(acc),
        .b(bias),
        .cin(1'b0),
        .s(digit_score),
        .cout()
    );

    wire [7:0] cand_score;
    wire [3:0] cand_id;
    max_forwarder_8bit winner_sel (
        .a(best_score),
        .b(digit_score),
        .id_a(best_id),
        .id_b(digit_idx),
        .max(cand_score),
        .id_max(cand_id)
    );

    always @(posedge clk) begin
        if (rst) begin
            state      <= S_IDLE;
            img_reg    <= 64'd0;
            digit_idx  <= 4'd0;
            row_idx    <= 3'd0;
            acc        <= 8'd0;
            best_score <= 8'd0;
            best_id    <= 4'd0;
            y          <= 4'd0;
            done       <= 1'b0;
        end else begin
            case (state)
                S_IDLE: begin
                    if (start) begin
                        img_reg   <= x_flat;
                        digit_idx <= 4'd0;
                        row_idx   <= 3'd0;
                        acc       <= 8'd0;
                        done      <= 1'b0;
                        state     <= S_PREFETCH;
                    end
                end

                S_PREFETCH: begin
                    state <= S_CALC;
                end

                S_CALC: begin
                    acc <= next_acc;
                    if (row_idx == 3'd7) begin
                        state <= S_COMPARE;
                    end else begin
                        row_idx <= row_idx + 3'd1;
                    end
                end

                S_COMPARE: begin
                    if (digit_idx == 4'd0) begin
                        best_score <= digit_score;
                        best_id    <= 4'd0;
                    end else begin
                        best_score <= cand_score;
                        best_id    <= cand_id;
                    end

                    acc     <= 8'd0;
                    row_idx <= 3'd0;

                    if (digit_idx == 4'd9) begin
                        y     <= cand_id;
                        done  <= 1'b1;
                        state <= S_IDLE;
                    end else begin
                        digit_idx <= digit_idx + 4'd1;
                        state     <= S_PREFETCH;
                    end
                end
            endcase
        end
    end
endmodule