// 4-to-2 Encoder
// Inputs : D[3:0]
// Outputs: Y[1:0]
// Valid  : Indicates that at least one input is active

module encoder_4to2 (
    input  wire [3:0] D,
    output reg  [1:0] Y,
    output reg        Valid
);

always @(*) begin
    // Default values
    Y     = 2'b00;
    Valid = 1'b0;

    case (D)
        4'b0001: begin
            Y     = 2'b00;
            Valid = 1'b1;
        end

        4'b0010: begin
            Y     = 2'b01;
            Valid = 1'b1;
        end

        4'b0100: begin
            Y     = 2'b10;
            Valid = 1'b1;
        end

        4'b1000: begin
            Y     = 2'b11;
            Valid = 1'b1;
        end

        default: begin
            Y     = 2'b00;
            Valid = 1'b0;
        end
    endcase
end

endmodule