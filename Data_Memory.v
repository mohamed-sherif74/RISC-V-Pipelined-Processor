// File: Data_Memory.v
module Data_Memory(
    input  wire        clk,
    input  wire        WE,
    input  wire [31:0] A,
    input  wire [31:0] WD,
    output wire [31:0] RD
);
    reg [31:0] mem [63:0];
    integer i;
    
    initial begin
        for (i = 0; i < 64; i = i + 1) begin
            mem[i] = 32'b0;
        end
    end
    
    assign RD = mem[A[31:2]];
    
    always @(posedge clk) begin
        if (WE) begin
            mem[A[31:2]] <= WD;
        end
    end
endmodule
