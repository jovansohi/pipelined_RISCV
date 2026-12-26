module Register_File (input clk, RegWriteWB, input [4:0] A1D, A2D, A3D, input [31:0] WD3WB, output [31:0] RD1D, RD2D );

reg [31:0] regs [0:31];

assign RD1D = (A1D == 0) ? 32'b0 : regs[A1D];
assign RD2D = (A2D == 0) ? 32'b0 : regs [A2D];

always @ (negedge clk)
begin
    if (RegWriteWB) regs[A3D] <= WD3WB;
end
endmodule
