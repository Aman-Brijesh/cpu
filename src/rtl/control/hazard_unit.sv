module hazard_unit(
    input logic [4:0]Rs1D,
    input logic [4:0]Rs2D,
    input logic [4:0]Rs1E,
    input logic [4:0]Rs2E,
    input logic [4:0]RdE,
    input logic [4:0]RdM,
    input logic [4:0]RdW,
    input logic RegWriteM,
    input logic RegWriteW,
    input logic [1:0]ResultSrcE,
    input logic PCSrcE,
    output logic [1:0] ForwardAE,
    output logic [1:0] ForwardBE,
    output logic StallF,
    output logic StallD,
    output logic FlushD,
    output logic FlushE
);

    logic loadUseHazard;
    always_comb begin
        ForwardAE = 2'b00;

        if ((Rs1E != 5'b00000) && (Rs1E == RdM) && RegWriteM) begin
            ForwardAE = 2'b10;
        end
        else if ((Rs1E != 5'b00000) && (Rs1E == RdW) && RegWriteW) begin
            ForwardAE = 2'b01;
        end
    end

    always_comb begin
         ForwardBE = 2'b00;

         if ((Rs2E != 5'b00000) &&
             (Rs2E == RdM) &&
             RegWriteM) begin
             ForwardBE = 2'b10;
         end
         else if ((Rs2E != 5'b00000) &&
                  (Rs2E == RdW) &&
                  RegWriteW) begin
             ForwardBE = 2'b01;
         end
     end

     assign loadUseHazard = (ResultSrcE == 2'b01) && (RdE != 5'b00000) && ((Rs1D == RdE) || (Rs2D == RdE));

     assign StallF = loadUseHazard && !PCSrcE;
     assign StallD = loadUseHazard && !PCSrcE;

     assign FlushD = PCSrcE;
     assign FlushE = loadUseHazard || PCSrcE;

endmodule
