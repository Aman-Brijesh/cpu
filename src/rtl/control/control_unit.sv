module control_unit(
    input logic [6:0]opcode,
    input logic [2:0] funct3,
    input logic funct7,
    output logic RegWriteD,
    output logic [1:0]ResultSrcD,
    output logic MemWriteD,
    output logic JumpD,
    output logic BranchD,
    output logic [1:0]AlUControlD,
    output logic ALUSrcD,
    output logic [1:0]ImmSrcD
);
always_comb begin
    RegWriteD = 1'b0;
    MemWriteD = 1'b0;
    JumpD = 1'b0;
    BranchD = 1'b0;
    ResultSrcD = 2'b00;
    AlUControlD = 2'b00;
    ALUSrcD = 1'b0;
    ImmSrcD = 2'b00;
    case(opcode)
        7'b0110011:begin //R type
            ResultSrcD = 2'b00;
            MemWriteD = 1'b0;
            JumpD = 1'b0;
            BranchD = 1'b0;
            ALUSrcD = 1'b0;
            case(funct3)
                3'b000:begin
                    RegWriteD = 1'b1;
                    case(funct7)
                        1'b0:AlUControlD = 2'b00;
                        1'b1:AlUControlD = 2'b01;
                    endcase
                end
                3'b111:begin
                    AlUControlD = 2'b10;
                    RegWriteD = 1'b1;
                end
                3'b110:begin
                    AlUControlD = 2'b11;
                    RegWriteD = 1'b1;
                end
            endcase


        end
        7'b0010011:begin//I type
            if(funct3 == 3'b000) begin
                RegWriteD = 1'b1;
                ResultSrcD = 2'b00;
                MemWriteD = 1'b0;
                JumpD = 1'b0;
                BranchD = 1'b0;
                AlUControlD = 2'b00;
                ALUSrcD = 1'b1;
                ImmSrcD = 2'b00;
            end
        end
        7'b0000011:begin//LW
            if(funct3 == 3'b010)begin
                RegWriteD = 1'b1;
                ResultSrcD = 2'b01;
                MemWriteD = 1'b0;
                JumpD = 1'b0;
                BranchD = 1'b0;
                AlUControlD = 2'b00;
                ALUSrcD = 1'b1;
                ImmSrcD = 2'b00;
            end
        end
        7'b0100011:begin//SW
            if(funct3 == 3'b010)begin
                RegWriteD = 1'b0;
                MemWriteD = 1'b1;
                JumpD = 1'b0;
                BranchD = 1'b0;
                AlUControlD = 2'b00;
                ALUSrcD = 1'b1;
                ImmSrcD = 2'b01;
            end
        end
        7'b1100011:begin//Beq
            if(funct3 == 3'b000)begin
                RegWriteD = 1'b0;
                MemWriteD = 1'b0;
                JumpD = 1'b0;
                BranchD = 1'b1;
                AlUControlD = 2'b01;
                ALUSrcD = 1'b0;
                ImmSrcD = 2'b10;
            end
        end
        7'b1101111:begin//JAL
            RegWriteD = 1'b1;
            ResultSrcD = 2'b10;
            MemWriteD = 1'b0;
            JumpD = 1'b1;
            BranchD = 1'b0;
            ImmSrcD = 2'b11;
        end
    endcase
end

endmodule
