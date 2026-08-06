// File: control_unit.v
module control_unit(
    input  wire [31:0] instruction,
    output reg         RegWrite,
    output reg         MemRead,
    output reg         MemWrite,
    output reg         MemtoReg,
    output reg         ALUSrc,
    output reg         Branch,
    output reg  [1:0]  ALUOp,
    output reg  [1:0]  ImmSrc 
);
wire [6:0] opcode;
assign opcode = instruction[6:0];

always @(*) begin
    RegWrite = 0;
    MemRead  = 0;
    MemWrite = 0;
    MemtoReg = 0;
    ALUSrc   = 0;
    Branch   = 0;
    ALUOp    = 2'b00;
    ImmSrc   = 2'b00;

    case(opcode)
        // R-Type 
        7'b0110011: begin
            RegWrite = 1;
            ALUSrc   = 0;
            ALUOp    = 2'b10;
        end
        // I-Type 
        7'b0010011: begin
            RegWrite = 1;
            ALUSrc   = 1;
            ALUOp    = 2'b10;
            ImmSrc   = 2'b00;
        end
        // Load Word
        7'b0000011: begin
            RegWrite = 1;
            MemRead  = 1;
            MemtoReg = 1;
            ALUSrc   = 1;
            ALUOp    = 2'b00;
            ImmSrc   = 2'b00;
        end
        // Store Word
        7'b0100011: begin
            MemWrite = 1;
            ALUSrc   = 1;
            ALUOp    = 2'b00;
            ImmSrc   = 2'b01;
        end
        // Branch (BEQ, etc.)
        7'b1100011: begin
            Branch = 1;
            ALUOp  = 2'b01;
            ImmSrc = 2'b10;
        end
        default: begin
        end
    endcase
end
endmodule
