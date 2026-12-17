module cpu(
    input logic clk,
    input logic rst
);

//fetch signals
logic [31:0] PCF;
logic [31:0] nextPC;
logic [31:0] PCPlus4F;
logic [31:0] InstrF;
logic StallF;
logic StallD;
logic FlushD;
assign PCPlus4F = PCF +32'd4;

//IF ID signals
logic [31:0] InstrD;
logic [31:0] PCD;
logic [31:0] PCPlus4D;

//decode signals
logic RegWriteD;
logic [1:0] ResultSrcD;
logic MemWriteD;
logic JumpD;
logic BranchD;
logic [1:0] ALUControlD;
logic ALUSrcD;
logic [1:0] ImmSrcD;

// register addresses from the decode-stage instruction
logic [4:0] Rs1D;
logic [4:0] Rs2D;
logic [4:0] RdD;

// register values and immediate in decode
logic [31:0] Rd1D;
logic [31:0] Rd2D;
logic [31:0] ImmExtD;

// signals coming back from the writeback stage
logic RegWriteW;
logic [4:0]  RdW;
logic [31:0] ResultW;

//execute signals
logic FlushE;

logic RegWriteE;
logic [1:0]  ResultSrcE;
logic MemWriteE;
logic JumpE;
logic BranchE;
logic [1:0]  ALUControlE;
logic ALUSrcE;

logic [31:0] PCE;
logic [4:0]  Rs1E;
logic [4:0]  Rs2E;
logic [4:0]  RdE;
logic [31:0] Rd1E;
logic [31:0] Rd2E;
logic [31:0] ImmExtE;
logic [31:0] PCPlus4E;

logic [1:0]  ForwardAE;
logic [1:0]  ForwardBE;

logic [31:0] SrcAE;
logic [31:0] SrcBE;
logic [31:0] WriteDataE;
logic [31:0] ALUResultE;
logic ZeroE;

logic [31:0] PCTargetE;
logic PCSrcE;
logic [31:0] ALUResultM;

//memory stage signals
logic RegWriteM;
logic [1:0]  ResultSrcM;
logic MemWriteM;
logic [31:0] WriteDataM;
logic [4:0]  RdM;
logic [31:0] PCPlus4M;
logic [31:0] ReadDataM;

//writeback signals
logic [1:0]  ResultSrcW;
logic [31:0] ALUResultW;
logic [31:0] ReadDataW;
logic [31:0] PCPlus4W;

assign Rs1D = InstrD[19:15];
assign Rs2D = InstrD[24:20];
assign RdD  = InstrD[11:7];

assign SrcBE = ALUSrcE ? ImmExtE : WriteDataE;

assign PCTargetE = PCE + ImmExtE;
assign PCSrcE    = (BranchE & ZeroE) | JumpE;
assign nextPC    = PCSrcE ? PCTargetE : PCPlus4F;

control_unit controlunit(
	.opcode     (InstrD[6:0]),
	.funct3     (InstrD[14:12]),
	.funct7     (InstrD[30]),
	.RegWriteD  (RegWriteD),
	.ResultSrcD (ResultSrcD),
	.MemWriteD  (MemWriteD),
	.JumpD      (JumpD),
	.BranchD    (BranchD),
	.AlUControlD(ALUControlD),
	.ALUSrcD    (ALUSrcD),
	.ImmSrcD    (ImmSrcD)
);

hazard_unit hazard_unit (
	.Rs1D      (Rs1D),
	.Rs2D      (Rs2D),
	.Rs1E      (Rs1E),
	.Rs2E      (Rs2E),
	.RdE       (RdE),
	.RdM       (RdM),
	.RdW       (RdW),
	.RegWriteM (RegWriteM),
	.RegWriteW (RegWriteW),
	.ResultSrcE(ResultSrcE),
	.PCSrcE    (PCSrcE),
	.ForwardAE (ForwardAE),
	.ForwardBE (ForwardBE),
	.StallF    (StallF),
	.StallD    (StallD),
	.FlushD    (FlushD),
	.FlushE    (FlushE)
);

pc pc (
	.stall(StallF),
	.reset(rst),
	.clk  (clk),
	.PCF_1(nextPC),
	.PCF  (PCF)
);

instruction_memory instruction_memory (
	.PCF(PCF),
	.RD (InstrF)
);

if_id if_id (
	.clk     (clk),
	.StallD  (StallD),
	.FlushD  (FlushD),
	.rst     (rst),
	.PCF     (PCF),
	.PCPlus4 (PCPlus4F),
	.instr_F (InstrF),
	.PCD     (PCD),
	.PCPlus4D(PCPlus4D),
	.InstrD  (InstrD)
);

register_file register_file (
	.clk(clk),
	.A1 (Rs1D),
	.A2 (Rs2D),
	.A3 (RdW),
	.WD3(ResultW),
	.WE (RegWriteW&~rst),
	.rd1(Rd1D),
	.rd2(Rd2D)
);
immediate_gen immediate_gen (
    .instruction (InstrD),
    .ImmSrcD     (ImmSrcD),
    .i_out       (ImmExtD)
);

id_exe id_exe (
	.clk        (clk),
	.rst        (rst),
	.FlushE     (FlushE),
	.RegWriteD  (RegWriteD),
	.ResultSrcD (ResultSrcD),
	.MemWriteD  (MemWriteD),
	.jumpD      (JumpD),
	.BranchD    (BranchD),
	.ALUControlD(ALUControlD),
	.ALUSRCD    (ALUSrcD),
	.PCD        (PCD),
	.Rs1D       (Rs1D),
	.Rs2D       (Rs2D),
	.RdD        (RdD),
	.Rd1D       (Rd1D),
	.Rd2D       (Rd2D),
	.ImmExtD    (ImmExtD),
	.PCPlus4D   (PCPlus4D),
	.RegWriteE  (RegWriteE),
	.ResultSrcE (ResultSrcE),
	.MemWriteE  (MemWriteE),
	.jumpE      (JumpE),
	.BranchE    (BranchE),
	.ALUControlE(ALUControlE),
	.ALUSRCE    (ALUSrcE),
	.PCE        (PCE),
	.Rs1E       (Rs1E),
	.Rs2E       (Rs2E),
	.RdE        (RdE),
	.Rd1E       (Rd1E),
	.Rd2E       (Rd2E),
	.ImmExtE    (ImmExtE),
	.PCPlus4E   (PCPlus4E)
);

alu alu (
	.A      (SrcAE),
	.B      (SrcBE),
	.Control(ALUControlE),
	.result (ALUResultE),
	.Zero   (ZeroE)
);

exe_mem exe_mem (
	.clk       (clk),
	.rst       (rst),
	.RegWriteE (RegWriteE),
	.ResultSrcE(ResultSrcE),
	.MemWriteE (MemWriteE),
	.ALUResult (ALUResultE),
	.WriteDataE(WriteDataE),
	.RdE       (RdE),
	.PCPlus4E  (PCPlus4E),
	.RegWriteM (RegWriteM),
	.ResultSrcM(ResultSrcM),
	.MemWriteM (MemWriteM),
	.ALUResultM(ALUResultM),
	.WriteDataM(WriteDataM),
	.RdM       (RdM),
	.PCPlus4M  (PCPlus4M)
);

data_memory data_memory (
	.clk(clk),
	.WE (MemWriteM & ~rst),
	.A  (ALUResultM),
	.WD (WriteDataM),
	.RD (ReadDataM)
);

mem_wb mem_wb (
	.clk       (clk),
	.rst       (rst),
	.RegWriteM (RegWriteM),
	.ResultSrcM(ResultSrcM),
	.ALUResultM(ALUResultM),
	.RD        (ReadDataM),
	.RdM       (RdM),
	.PCPlus4M  (PCPlus4M),
	.RegWriteW (RegWriteW),
	.ResultSrcW(ResultSrcW),
	.ALUResultW(ALUResultW),
	.ReadDataW (ReadDataW),
	.RdW       (RdW),
	.PCPlus4W  (PCPlus4W)
);
always_comb begin
    case (ForwardAE)
        2'b00:   SrcAE = Rd1E;
        2'b01:   SrcAE = ResultW;
        2'b10:   SrcAE = ALUResultM;
        default: SrcAE = Rd1E;
    endcase
end

always_comb begin
    case (ForwardBE)
        2'b00:   WriteDataE = Rd2E;
        2'b01:   WriteDataE = ResultW;
        2'b10:   WriteDataE = ALUResultM;
        default: WriteDataE = Rd2E;
    endcase
end

always_comb begin
    case (ResultSrcW)
        2'b00:   ResultW = ALUResultW;
        2'b01:   ResultW = ReadDataW;
        2'b10:   ResultW = PCPlus4W;
        default: ResultW = 32'b0;
    endcase
end

endmodule
