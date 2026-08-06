//File: Branch_Predictor.v
module Branch_Predictor(
    input  wire        clk,
    input  wire        reset,
    input  wire [31:0] pc_fetch,
    output wire        predict_taken,
    input  wire [31:0] pc_mem,
    input  wire        branch_mem,
    input  wire        branch_taken_mem
);
    reg [15:0] bht; 
    
    wire [3:0] index_fetch = pc_fetch[5:2];
    assign predict_taken = bht[index_fetch];
    
    wire [3:0] index_mem = pc_mem[5:2];

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            bht <= 16'b0;
        end 
        else if (branch_mem) begin
            bht[index_mem] <= branch_taken_mem;
        end
    end
endmodule
