module weight_rom #(
    parameter WEIGHTS_FILE = "data/weights_rom.hex",
    parameter BIASES_FILE  = "data/biases_rom.hex"
) (
    input  wire       clk,
    input  wire [3:0] digit,
    input  wire [2:0] row,
    output wire [3:0] w0,
    output wire [3:0] w1,
    output wire [3:0] w2,
    output wire [3:0] w3,
    output wire [3:0] w4,
    output wire [3:0] w5,
    output wire [3:0] w6,
    output wire [3:0] w7,
    output wire [7:0] bias
);
    reg [31:0] weights_mem [0:79];
    reg [7:0]  biases_mem  [0:9];

    reg [31:0] row_word;
    reg [7:0]  bias_reg;

    initial begin
        $readmemh(WEIGHTS_FILE, weights_mem);
        $readmemh(BIASES_FILE,  biases_mem);
    end

    always @(posedge clk) begin
        row_word <= weights_mem[{digit, row}];
        bias_reg <= biases_mem[digit];
    end

    assign w0   = row_word[31:28];
    assign w1   = row_word[27:24];
    assign w2   = row_word[23:20];
    assign w3   = row_word[19:16];
    assign w4   = row_word[15:12];
    assign w5   = row_word[11:8];
    assign w6   = row_word[7:4];
    assign w7   = row_word[3:0];
    assign bias = bias_reg;
endmodule