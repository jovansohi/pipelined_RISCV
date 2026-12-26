module Register_File (input clk, RegWriteWB, input [4:0] A1, A2, A3, input [31:0] WD3, output [31:0] RD1, RD2 );

reg [31:0] regs [0:31];

assign RD1 = (A1 == 0) ? 32'b0 : regs[A1];
assign RD2 = (A2 == 0) ? 32'b0 : regs [A2];

always @ (negedge clk)
begin
    if (RegWriteWB) regs[A3] <= WD3;
end
endmodule

