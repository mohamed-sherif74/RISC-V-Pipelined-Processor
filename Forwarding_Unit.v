//File: Forwarding_Unit.v
module Forwarding_Unit(
    input wire [4:0] rs1_E,
    input wire [4:0] rs2_E,
    input wire [4:0] rd_M,
    input wire [4:0] rd_W,
    input wire RegWrite_M,
    input wire RegWrite_W,
    output reg [1:0] ForwardA,
    output reg [1:0] ForwardB
);
always @(*) begin
    if (RegWrite_M && (rd_M != 0) && (rd_M == rs1_E))
        ForwardA = 2'b10;
    else if (RegWrite_W && (rd_W != 0) && (rd_W == rs1_E))
        ForwardA = 2'b01;
    else
        ForwardA = 2'b00;

    if (RegWrite_M && (rd_M != 0) && (rd_M == rs2_E))
        ForwardB = 2'b10;
    else if (RegWrite_W && (rd_W != 0) && (rd_W == rs2_E))
        ForwardB = 2'b01;
    else
        ForwardB = 2'b00;
end
endmodule
