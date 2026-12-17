module register_file(
    input logic clk,
    input logic [4:0] A1,
    input logic [4:0] A2,
    input logic [4:0] A3,
    input logic [31:0] WD3,
    input logic WE,
    output logic [31:0] rd1,
    output logic [31:0] rd2
);
logic [31:0] memory_array[31:0];

initial begin
    for(int i=0;i<32;i++)
        memory_array[i] = 32'b0;
end

assign rd1 = (A1  == 5'b00000)?32'b0:memory_array[A1];
assign rd2 = (A2  == 5'b00000)?32'b0:memory_array[A2];

always @( negedge clk ) begin
    if(WE& A3!= 5'b00000) begin
        memory_array[A3]<=WD3;
    end

end

endmodule
