`timescale 1ns/1ps

module encoder_4to2_tb;

    reg  [3:0] D;
    wire [1:0] Y;
    wire       Valid;

    // Instantiate the encoder
    encoder_4to2 uut (
        .D(D),
        .Y(Y),
        .Valid(Valid)
    );

    initial begin

        // Create VCD waveform file
        $dumpfile("encoder_4to2.vcd");
        $dumpvars(0, encoder_4to2_tb);

        // Display output
        $display("Time\tD\tY\tValid");
        $display("-------------------------");

        // Test 1: No input
        D = 4'b0000;
        #10;

        // Test 2: D0 active
        D = 4'b0001;
        #10;

        // Test 3: D1 active
        D = 4'b0010;
        #10;

        // Test 4: D2 active
        D = 4'b0100;
        #10;

        // Test 5: D3 active
        D = 4'b1000;
        #10;

        // Test 6: Invalid multiple inputs
        D = 4'b0011;
        #10;

        // Finish simulation
        $finish;
    end

    // Monitor changes
    initial begin
        $monitor("%0t\t%b\t%b\t%b",
                 $time, D, Y, Valid);
    end

endmodule