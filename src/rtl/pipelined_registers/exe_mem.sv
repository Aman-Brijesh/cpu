module exe_mem(
  input logic clk,
  input logic rst,
  input logic RegWriteE,
  input logic [1:0]ResultSrcE,
  input logic MemWriteE,
  input logic [31:0]ALUResult,
  input logic [31:0]WriteDataE,
  input logic [4:0]RdE,
  input logic [31:0]PCPlus4E,
  output logic RegWriteM,
  output logic [1:0]ResultSrcM,
  output logic MemWriteM,
  output logic [31:0]ALUResultM,
  output logic [31:0]WriteDataM,
  output logic [4:0]RdM,
  output logic [31:0]PCPlus4M
);

always_ff @(posedge clk) begin
	if(rst)begin
	    RegWriteM<='0;
		ResultSrcM<=0;
		MemWriteM<='0;
		ALUResultM<='0;
		WriteDataM<='0;
		RdM<='0;
		PCPlus4M<='0;
	end
	else begin
    RegWriteM<=RegWriteE;
    ResultSrcM<=ResultSrcE;
    MemWriteM<=MemWriteE;
    ALUResultM<=ALUResult;
    WriteDataM<=WriteDataE;
    RdM<=RdE;
    PCPlus4M<=PCPlus4E;
	end
end

endmodule
