module immediate_gen(
input logic [31:0] instruction,
input logic [1:0]ImmSrcD,
output logic [31:0] i_out
);
always_comb begin
    case (ImmSrcD)
    2'b00: i_out = {{20{instruction[31]}},
                    instruction[31:20]};           // I-type

    2'b01: i_out = {{20{instruction[31]}},
                    instruction[31:25],
                    instruction[11:7]};           // S-type

    2'b10: i_out = {{19{instruction[31]}},
                    instruction[31],
                    instruction[7],
                    instruction[30:25],
                    instruction[11:8],
                    1'b0};                        // B-type

    2'b11: i_out = {{11{instruction[31]}},
                    instruction[31],
                    instruction[19:12],
                    instruction[20],
                    instruction[30:21],
                    1'b0};                        // J-type

    default: i_out = 32'b0;
    endcase
end

endmodule
