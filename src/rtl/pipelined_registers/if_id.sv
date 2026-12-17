module if_id(
    input logic clk,
    input logic StallD,
    input logic FlushD,
    input logic rst,
    input logic [31:0]PCF,
    input logic [31:0]PCPlus4,
    input logic [31:0] instr_F,
    output logic [31:0]PCD,
    output logic [31:0]PCPlus4D,
    output logic [31:0] InstrD
);


always @(posedge clk) begin
    if(rst)begin
        InstrD <= 32'h000000;
        PCD<=32'h000000;
        PCPlus4D<=32'h000000;
    end
    else if(FlushD) begin
        InstrD <= 32'h000000;
        PCD<=32'h000000;
        PCPlus4D<=32'h000000;
    end
    else if(StallD)begin
        InstrD<=InstrD;
        PCD<=PCD;
        PCPlus4D<=PCPlus4D;
    end
    else begin
        InstrD<=instr_F;
        PCD<=PCF;
        PCPlus4D<=PCPlus4;
    end
end

endmodule
