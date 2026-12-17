module instruction_memory(
    input logic [31:0] PCF,
    output logic [31:0] RD
);
    logic [31:0]memory[0:31];

    initial begin
        for(int i=0;i<32;i++) begin
            memory[i] = 32'h00000013;
        end
        memory[0] = 32'h00500093;  // addi x1, x0, 5
        memory[1] = 32'h00700113;  // addi x2, x0, 7
        memory[2] = 32'h002081B3;  // add  x3, x1, x2
    end

    assign RD = memory[PCF[6:2]];

endmodule
