module alu(
input logic [31:0] A,
input logic [31:0] B,
input logic [1:0]Control,
output logic [31:0] result,
output logic Zero
);

always_comb begin
	case(Control)
	    2'b00: result = A+B; //add
		2'b01: result = A-B; //sub
		2'b10: result = A&B; //and
		2'b11: result = A|B; //Control
		default: result = 32'b0;
	endcase

end
    assign Zero = (result == 32'b0);
endmodule
