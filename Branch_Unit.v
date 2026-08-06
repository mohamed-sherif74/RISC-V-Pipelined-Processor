//File: Branch_Unit.v
module Branch_Unit(
    input wire Branch_M,
    input wire Zero_M,
    output wire PCSrc_M
);
    assign PCSrc_M = Branch_M & Zero_M;
endmodule
