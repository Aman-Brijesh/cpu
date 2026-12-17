module id_exe(
    input logic clk,
    input logic rst,
    input logic FlushE,
    input logic RegWriteD,
    input logic [1:0] ResultSrcD,
    input logic MemWriteD,
    input logic jumpD,
    input logic BranchD,
    input logic [1:0]ALUControlD,
    input logic ALUSRCD,
    input logic [31:0]PCD,
    input logic [4:0] Rs1D,
    input logic [4:0]Rs2D,
    input logic [4:0]RdD,
    input logic [31:0]Rd1D,
    input logic [31:0]Rd2D,
    input logic [31:0] ImmExtD,
    input logic [31:0] PCPlus4D,
    output logic RegWriteE,
    output logic [1:0] ResultSrcE,
    output logic MemWriteE,
    output logic jumpE,
    output logic BranchE,
    output logic [1:0]ALUControlE,
    output logic ALUSRCE,
    output logic [31:0]PCE,
    output logic [4:0] Rs1E,
    output logic [4:0]Rs2E,
    output logic [4:0]RdE,
    output logic [31:0]Rd1E,
    output logic [31:0]Rd2E,
    output logic [31:0] ImmExtE,
    output logic [31:0] PCPlus4E
);

always_ff @(posedge clk) begin
	if(rst) begin
	    RegWriteE<=32'h000000;
		ResultSrcE<=32'h000000;
		MemWriteE<=32'h000000;
		jumpE<=32'h000000;
		BranchE<=32'h000000;
		ALUControlE<=32'h000000;
		ALUSRCE<=32'h000000;
		PCE<=32'h000000;
		Rs1E<=32'h000000;
		Rs2E<=32'h000000;
		RdE<=32'h000000;
		Rd1E<=32'h000000;
		Rd2E<=32'h000000;
		ImmExtE<=32'h000000;
		PCPlus4E<=32'h000000;
	end
	else if(FlushE) begin
        RegWriteE<=32'h000000;
        ResultSrcE<=32'h000000;
        MemWriteE<=32'h000000;
        jumpE<=32'h000000;
        BranchE<=32'h000000;
        ALUControlE<=32'h000000;
        ALUSRCE<=32'h000000;
        PCE<=32'h000000;
        Rs1E<=32'h000000;
        Rs2E<=32'h000000;
        RdE<=32'h000000;
        Rd1E<=32'h000000;
        Rd2E<=32'h000000;
        ImmExtE<=32'h000000;
        PCPlus4E<=32'h000000;
	end
	else begin
    RegWriteE<=RegWriteD;
    ResultSrcE<=ResultSrcD;
    MemWriteE<=MemWriteD;
    jumpE<=jumpD;
    BranchE<=BranchD;
    ALUControlE<=ALUControlD;
    ALUSRCE<=ALUSRCD;
    PCE<=PCD;
    Rs1E<=Rs1D;
    Rs2E<=Rs2D;
    RdE<=RdD;
    Rd1E<=Rd1D;
    Rd2E<=Rd2D;
    ImmExtE<=ImmExtD;
    PCPlus4E<=PCPlus4D;
	end
end

endmodule
