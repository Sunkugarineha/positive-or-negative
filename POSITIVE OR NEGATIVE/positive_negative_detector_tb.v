// ============================================================
// Testbench for Positive or Negative Number Detector
// ============================================================

`timescale 1ns/1ps

module positive_negative_detector_tb;

    reg signed [7:0] number;

    wire positive;
    wire negative;
    wire zero;

    // Instantiate the design
    positive_negative_detector uut (
        .number(number),
        .positive(positive),
        .negative(negative),
        .zero(zero)
    );

    // Generate waveform
    initial begin
        $dumpfile("positive_negative.vcd");
        $dumpvars(0, positive_negative_detector_tb);
    end

    // Test cases
    initial begin

        // Zero
        number = 0;
        #10;

        // Positive numbers
        number = 1;
        #10;

        number = 10;
        #10;

        number = 25;
        #10;

        number = 50;
        #10;

        number = 100;
        #10;

        // Negative numbers
        number = -1;
        #10;

        number = -10;
        #10;

        number = -25;
        #10;

        number = -50;
        #10;

        number = -100;
        #10;

        $finish;

    end

    // Display results
    initial begin
        $monitor(
            "Time=%0t | Number=%0d | Positive=%b | Negative=%b | Zero=%b",
            $time,
            number,
            positive,
            negative,
            zero
        );
    end

endmodule