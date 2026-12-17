module mem_wb(
    input logic clk,
    input logic rst,
    input logic RegWriteM,
    input logic [1:0]ResultSrcM,
    input logic [31:0]ALUResultM,
    input logic [31:0]RD,
    input logic [4:0]RdM,
    input logic [31:0]PCPlus4M,
    output logic RegWriteW,
    output logic [1:0]ResultSrcW,
    output logic [31:0]ALUResultW,
    output logic [31:0]ReadDataW,
    output logic [4:0]RdW,
    output logic [31:0]PCPlus4W
);

always_ff @(posedge clk) begin
	if(rst) begin
	    RegWriteW<='0;
		ResultSrcW<='0;
		ALUResultW<='0;
		ReadDataW<='0;
		RdW<='0;
		PCPlus4W<='0;
	end
	else begin
        RegWriteW<=RegWriteM;
        ResultSrcW<=ResultSrcM;
        ALUResultW<=ALUResultM;
        ReadDataW<=RD;
        RdW<=RdM;
        PCPlus4W<=PCPlus4M;
	end
end

endmodule
