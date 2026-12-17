module data_memory(
    input logic clk,
    input logic WE,
    input logic [31:0] A,
    input logic [31:0]WD,
    output logic [31:0] RD
);

logic [31:0] memory[0:31];

always @(posedge clk) begin
    if(WE) begin
        memory[A[6:2]]<=WD;
    end
end
assign RD = memory[A[6:2]];

endmodule
