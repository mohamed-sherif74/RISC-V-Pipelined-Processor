//File: Hazard_Detection_Unit.v
module Hazard_Detection_Unit(
    input wire [4:0] rs1_D,
    input wire [4:0] rs2_D,
    input wire [4:0] rd_E,
    input wire MemtoReg_E,
    input wire PCSrc_M,
    output reg StallF,
    output reg StallD,
    output reg FlushE,
    output reg FlushD
);
always @(*) begin
    StallF = 0; StallD = 0; FlushE = 0; FlushD = 0;
    
    if (MemtoReg_E && ((rd_E == rs1_D) || (rd_E == rs2_D))) begin
        StallF = 1;
        StallD = 1;
        FlushE = 1;
    end
    
    if (PCSrc_M) begin
        FlushD = 1;
        FlushE = 1;
    end
end
endmodule
