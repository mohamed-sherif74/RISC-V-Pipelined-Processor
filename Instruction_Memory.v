//File: Instruction_Memeory.v
module Instruction_Memory(
    input  wire        rst,
    input  wire [31:0] A,
    output wire [31:0] RD
);
    reg [31:0] mem [63:0];
    
    assign RD = (rst == 1'b1) ? 32'b0 : mem[A[31:2]];

    initial begin
	$readmemh("memfile.hex", mem);
    end
endmodule
