// File: immediate_generator.v
module immediate_generator(
    input  wire [31:0] instruction,
    input  wire [1:0]  ImmSrc,
    output reg  [31:0] immediate
);
always @(*) begin
    case(ImmSrc)
        // I-Type (Load, I-type ALU)
        2'b00: begin
            immediate = {{20{instruction[31]}}, instruction[31:20]};
        end
        // S-Type (Store)
        2'b01: begin
            immediate = {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};
        end
        // B-Type (Branch)
        2'b10: begin
            immediate = {{20{instruction[31]}}, instruction[7], instruction[30:25], instruction[11:8], 1'b0};
        end
        // Default
        default: begin
            immediate = 32'b0;
        end
    endcase
end
endmodule
