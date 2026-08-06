//File: EX_MEM.v
module EX_MEM(
    input wire clk, reset, flush,
    input wire RegWrite_E, MemtoReg_E, MemWrite_E, Branch_E, Zero_E,
    input wire [31:0] ALU_Result_E, WriteData_E, PCTarget_E,
    input wire [4:0] rd_E,
    output reg RegWrite_M, MemtoReg_M, MemWrite_M, Branch_M, Zero_M,
    output reg [31:0] ALU_Result_M, WriteData_M, PCTarget_M,
    output reg [4:0] rd_M
);
always @(posedge clk or posedge reset) begin
    if (reset || flush) begin
        RegWrite_M <= 0; 
	MemtoReg_M <= 0; 
	MemWrite_M <= 0; 
	Branch_M <= 0; 
	Zero_M <= 0;
        ALU_Result_M <= 0; 
	WriteData_M <= 0; 
	PCTarget_M <= 0; 
	rd_M <= 0;
    end else begin
        RegWrite_M <= RegWrite_E; 
	MemtoReg_M <= MemtoReg_E; 
	MemWrite_M <= MemWrite_E;
        Branch_M <= Branch_E; 
	Zero_M <= Zero_E;
        ALU_Result_M <= ALU_Result_E; 
	WriteData_M <= WriteData_E; 
        PCTarget_M <= PCTarget_E; 
	rd_M <= rd_E;
    end
end
endmodule
