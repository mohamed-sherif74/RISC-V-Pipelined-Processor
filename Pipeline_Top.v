// File: Pipeline_Top.v
module Pipeline_Top(
    input wire clk,
    input wire reset
);

    // 1. Fetch Stage (IF) Wires
    wire [31:0] PC_Next, PC_F, PCPlus4_F, Instr_F;
    
    // 2. Decode Stage (ID) Wires
    wire [31:0] PC_D, Instr_D, RD1_D, RD2_D, Imm_D;
    wire RegWrite_D, MemRead_D, MemWrite_D, MemtoReg_D, ALUSrc_D, Branch_D;
    wire [1:0] ALUOp_D, ImmSrc_D;
    wire [2:0] ALU_Control_D;
    
    wire [4:0] rs1_D = Instr_D[19:15];
    wire [4:0] rs2_D = Instr_D[24:20];
    wire [4:0] rd_D  = Instr_D[11:7];

    // 3. Execute Stage (EX) Wires
    wire RegWrite_E, MemtoReg_E, MemWrite_E, Branch_E, ALUSrc_E;
    wire [2:0] ALU_Control_E;
    wire [31:0] RD1_E, RD2_E, Imm_E, PC_E;
    wire [4:0] rs1_E, rs2_E, rd_E;
    
    wire [31:0] SrcA_E, SrcB_E, WriteData_E, ALU_Result_E, PCTarget_E;
    wire Zero_E, PCSrc_E;

    // 4. Memory Stage (MEM) Wires
    wire RegWrite_M, MemtoReg_M, MemWrite_M, Branch_M, Zero_M;
    wire [31:0] ALU_Result_M, WriteData_M, PCTarget_M, ReadData_M;
    wire [4:0] rd_M;

    // 5. Writeback Stage (WB) Wires
    wire RegWrite_W, MemtoReg_W;
    wire [31:0] ALU_Result_W, ReadData_W, Result_W;
    wire [4:0] rd_W;
    wire [1:0] ForwardAE, ForwardBE;
    wire StallF, StallD, FlushE, FlushD;


    // --- FETCH STAGE ---
    assign PC_Next = PCSrc_E ? PCTarget_E : PCPlus4_F;

    pc pc_inst(
        .clk(clk), 
        .reset(reset), 
        .next_pc(PC_Next), 
        .pc(PC_F)
    );
    
    PC_Adder pc_adder_inst(
        .a(PC_F), 
        .b(32'd4), 
        .c(PCPlus4_F)
    );
    
    Instruction_Memory imem_inst(
        .rst(reset), 
        .A(PC_F), 
        .RD(Instr_F)
    );
    
    IF_ID if_id_inst(
        .clk(clk), 
        .reset(reset | FlushD), 
        .pc_in(PC_F), 
        .instruction_in(Instr_F),
        .pc_out(PC_D), 
        .instruction_out(Instr_D)
    );


    // --- DECODE STAGE ---
    control_unit cu_inst(
        .instruction(Instr_D),
        .RegWrite(RegWrite_D),
        .MemRead(MemRead_D),
        .MemWrite(MemWrite_D),
        .MemtoReg(MemtoReg_D),
        .ALUSrc(ALUSrc_D),
        .Branch(Branch_D),
        .ALUOp(ALUOp_D),
        .ImmSrc(ImmSrc_D)
    );

    register_file rf_inst(
        .clk(clk), 
        .reset(reset),
        .reg_write(RegWrite_W), 
        .read_reg1(rs1_D), 
        .read_reg2(rs2_D), 
        .write_reg(rd_W), 
        .write_data(Result_W), 
        .read_data1(RD1_D), 
        .read_data2(RD2_D)
    );

    immediate_generator imm_gen_inst(
        .instruction(Instr_D), 
        .ImmSrc(ImmSrc_D), 
        .immediate(Imm_D)
    );

    ALU_Control alu_ctrl_inst(
        .ALUOp(ALUOp_D), 
        .funct3(Instr_D[14:12]), 
        .funct7(Instr_D[31:25]), 
        .ALU_Control(ALU_Control_D)
    );

    ID_EX id_ex_inst(
        .clk(clk), 
        .reset(reset), 
        .flush(FlushE),
        .RegWrite_D(RegWrite_D), .MemtoReg_D(MemtoReg_D), .MemWrite_D(MemWrite_D), 
        .Branch_D(Branch_D), .ALUSrc_D(ALUSrc_D), .ALU_Control_D(ALU_Control_D),
        .RD1_D(RD1_D), .RD2_D(RD2_D), .Imm_D(Imm_D), .PC_D(PC_D),
        .rs1_D(rs1_D), .rs2_D(rs2_D), .rd_D(rd_D),
        
        .RegWrite_E(RegWrite_E), .MemtoReg_E(MemtoReg_E), .MemWrite_E(MemWrite_E), 
        .Branch_E(Branch_E), .ALUSrc_E(ALUSrc_E), .ALU_Control_E(ALU_Control_E),
        .RD1_E(RD1_E), .RD2_E(RD2_E), .Imm_E(Imm_E), .PC_E(PC_E),
        .rs1_E(rs1_E), .rs2_E(rs2_E), .rd_E(rd_E)
    );


    // --- EXECUTE STAGE ---
    assign SrcA_E = (ForwardAE == 2'b10) ? ALU_Result_M : 
                    (ForwardAE == 2'b01) ? Result_W : RD1_E;
                    
    assign WriteData_E = (ForwardBE == 2'b10) ? ALU_Result_M : 
                         (ForwardBE == 2'b01) ? Result_W : RD2_E;

    assign SrcB_E = ALUSrc_E ? Imm_E : WriteData_E;

    ALU alu_inst(
        .A(SrcA_E), 
        .B(SrcB_E), 
        .ALU_Control(ALU_Control_E), 
        .Result(ALU_Result_E), 
        .Zero(Zero_E)
    );

    assign PCTarget_E = PC_E + Imm_E;
    assign PCSrc_E = Branch_E & Zero_E;

    EX_MEM ex_mem_inst(
        .clk(clk), 
        .reset(reset), 
        .flush(1'b0), 
        .RegWrite_E(RegWrite_E), .MemtoReg_E(MemtoReg_E), .MemWrite_E(MemWrite_E), 
        .Branch_E(Branch_E), .Zero_E(Zero_E),
        .ALU_Result_E(ALU_Result_E), .WriteData_E(WriteData_E), .PCTarget_E(PCTarget_E), .rd_E(rd_E),
        
        .RegWrite_M(RegWrite_M), .MemtoReg_M(MemtoReg_M), .MemWrite_M(MemWrite_M), 
        .Branch_M(Branch_M), .Zero_M(Zero_M),
        .ALU_Result_M(ALU_Result_M), .WriteData_M(WriteData_M), .PCTarget_M(PCTarget_M), .rd_M(rd_M)
    );


    // --- MEMORY STAGE ---
    
    Data_Memory dmem_inst(
        .clk(clk), 
        .WE(MemWrite_M), 
        .A(ALU_Result_M), 
        .WD(WriteData_M), 
        .RD(ReadData_M)
    );

    MEM_WB mem_wb_inst(
        .clk(clk), 
        .reset(reset),
        .RegWrite_M(RegWrite_M), .MemtoReg_M(MemtoReg_M),
        .ALU_Result_M(ALU_Result_M), .ReadData_M(ReadData_M), .rd_M(rd_M),
        
        .RegWrite_W(RegWrite_W), .MemtoReg_W(MemtoReg_W),
        .ALU_Result_W(ALU_Result_W), .ReadData_W(ReadData_W), .rd_W(rd_W)
    );

    // --- WRITEBACK STAGE ---
    assign Result_W = MemtoReg_W ? ReadData_W : ALU_Result_W;

    // --- HAZARD & FORWARDING UNITS ---
    Forwarding_Unit fw_inst(
        .rs1_E(rs1_E), 
        .rs2_E(rs2_E), 
        .rd_M(rd_M), 
        .rd_W(rd_W), 
        .RegWrite_M(RegWrite_M), 
        .RegWrite_W(RegWrite_W), 
        .ForwardA(ForwardAE), 
        .ForwardB(ForwardBE)
    );

    Hazard_Detection_Unit hz_inst(
        .rs1_D(rs1_D), 
        .rs2_D(rs2_D), 
        .rd_E(rd_E), 
        .MemtoReg_E(MemtoReg_E), 
        .PCSrc_M(PCSrc_E), 
        .StallF(StallF), 
        .StallD(StallD), 
        .FlushE(FlushE), 
        .FlushD(FlushD)
    );

endmodule
