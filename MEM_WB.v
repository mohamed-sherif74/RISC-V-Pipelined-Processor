//File: MEM_WB.v
module MEM_WB(
    input wire clk, reset,
    input wire RegWrite_M, MemtoReg_M,
    input wire [31:0] ALU_Result_M, ReadData_M,
    input wire [4:0] rd_M,
    output reg RegWrite_W, MemtoReg_W,
    output reg [31:0] ALU_Result_W, ReadData_W,
    output reg [4:0] rd_W
);
always @(posedge clk or posedge reset) begin
    if (reset) begin
        RegWrite_W <= 0; 
	MemtoReg_W <= 0;
        ALU_Result_W <= 0; 
	ReadData_W <= 0; 
	rd_W <= 0;
    end else begin
        RegWrite_W <= RegWrite_M; 
	MemtoReg_W <= MemtoReg_M;
        ALU_Result_W <= ALU_Result_M; 
	ReadData_W <= ReadData_M; 
	rd_W <= rd_M;
    end
end
endmodule
