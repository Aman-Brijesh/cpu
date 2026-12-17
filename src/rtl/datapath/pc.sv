module pc(
    input logic stall,
    input logic reset,
    input logic clk,
    input logic [31:0]PCF_1,
    output logic [31:0]PCF
);

always_ff @(posedge clk) begin
	if(reset)begin
	    PCF <=0;
	end
	else if(stall)begin
	    PCF<=PCF;
	end
	else begin
	    PCF<=PCF_1;
	end
end
endmodule
