// ============================================================
// Positive or Negative Number Detector
// Verilog HDL
// ============================================================

module positive_negative_detector (
    input  wire signed [7:0] number,

    output reg positive,
    output reg negative,
    output reg zero
);

    always @(*) begin

        // Default values
        positive = 1'b0;
        negative = 1'b0;
        zero     = 1'b0;

        if (number > 0)
            positive = 1'b1;

        else if (number < 0)
            negative = 1'b1;

        else
            zero = 1'b1;

    end

endmodule