// File: ALU_Control.v
module ALU_Control(
    input  wire [1:0] ALUOp,
    input  wire [2:0] funct3,
    input  wire [6:0] funct7,
    output reg  [2:0] ALU_Control  );
always @(*) begin
    case(ALUOp)
        // LW / SW -> ADD
        2'b00: begin
            ALU_Control = 3'b000;
        end
        // Branch -> SUB
        2'b01: begin
            ALU_Control = 3'b010;
        end
        // R-Type / I-Type
        2'b10: begin
            case(funct3)
                3'b000: begin
                    if (funct7 == 7'b0100000)
                        ALU_Control = 3'b010;   // SUB
                    else
                        ALU_Control = 3'b000;   // ADD
                end
                3'b001: ALU_Control = 3'b001;   // SLL (Shift Left)
                3'b100: ALU_Control = 3'b100;   // XOR
                3'b101: ALU_Control = 3'b101;   // SRL (Shift Right)
                3'b110: ALU_Control = 3'b110;   // OR
                3'b111: ALU_Control = 3'b111;   // AND
                default: ALU_Control = 3'b000;
            endcase
        end
        default: begin
            ALU_Control = 3'b000;
        end
    endcase
end
endmodule
