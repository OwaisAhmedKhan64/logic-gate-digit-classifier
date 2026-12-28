`timescale 1ns/1ps

module tb_digit_classifier;
    localparam NUM_TESTS = 360;

    reg         clk;
    reg         rst;
    reg         start;
    reg  [63:0] x_flat;
    wire [3:0]  y;
    wire        done;

    reg  [63:0] test_images [0:NUM_TESTS-1];
    reg  [3:0]  test_labels [0:NUM_TESTS-1];

    integer i;
    integer correct;
    real    accuracy;

    digit_classifier uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .x_flat(x_flat),
        .y(y),
        .done(done)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    initial begin
        $readmemh("data/test_x_all.hex", test_images);
        $readmemh("data/test_y_all.hex", test_labels);

        rst     = 1'b1;
        start   = 1'b0;
        x_flat  = 64'd0;
        correct = 0;

        @(negedge clk);
        @(negedge clk);
        rst = 1'b0;

        for (i = 0; i < NUM_TESTS; i = i + 1) begin
            @(negedge clk);
            x_flat = test_images[i];
            start  = 1'b1;

            @(negedge clk);
            start  = 1'b0;

            wait (done == 1'b1);
            #1;

            if (i < 10) begin
                $display("Sample %0d | True: %0d | Hardware Predicted: %0d",
                         i, test_labels[i], y);
            end

            if (y === test_labels[i]) begin
                correct = correct + 1;
            end
        end

        accuracy = (correct * 100.0) / NUM_TESTS;
        $display("==========================================");
        $display(" VERILOG HARDWARE TEST COMPLETE");
        $display(" Correct  : %0d / %0d", correct, NUM_TESTS);
        $display(" Accuracy : %0.2f%%", accuracy);
        $display("==========================================");

        $finish;
    end
endmodule