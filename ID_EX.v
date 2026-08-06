//File: ID_EX.v
module ID_EX(
    input wire clk, reset, flush,
    input wire RegWrite_D, MemtoReg_D, MemWrite_D, Branch_D, ALUSrc_D,
    input wire [2:0] ALU_Control_D,
    input wire [31:0] RD1_D, RD2_D, Imm_D, PC_D,
    input wire [4:0] rs1_D, rs2_D, rd_D,
    output reg RegWrite_E, MemtoReg_E, MemWrite_E, Branch_E, ALUSrc_E,
    output reg [2:0] ALU_Control_E,
    output reg [31:0] RD1_E, RD2_E, Imm_E, PC_E,
    output reg [4:0] rs1_E, rs2_E, rd_E
);
always @(posedge clk or posedge reset) begin
    if (reset || flush) begin
        RegWrite_E <= 0; 
	MemtoReg_E <= 0; 
	MemWrite_E <= 0; 
	Branch_E <= 0; 
	ALUSrc_E <= 0;
        ALU_Control_E <= 3'b0;
        RD1_E <= 0; 
	RD2_E <= 0; 
	Imm_E <= 0; 
	PC_E <= 0;
        rs1_E <= 0; rs2_E <= 0; rd_E <= 0;
    end else begin
        RegWrite_E <= RegWrite_D; 
	MemtoReg_E <= MemtoReg_D; 
	MemWrite_E <= MemWrite_D; 
        Branch_E <= Branch_D; 
	ALUSrc_E <= ALUSrc_D; 
	ALU_Control_E <= ALU_Control_D;
        RD1_E <= RD1_D; 
	RD2_E <= RD2_D; 
	Imm_E <= Imm_D; 
	PC_E <= PC_D;
        rs1_E <= rs1_D; 
	rs2_E <= rs2_D; 
	rd_E <= rd_D;
    end
end
endmodule