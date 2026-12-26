module DMEM#(parameter DataAddrW = 14)
             (input clk, MemWriteM,
             input [31:0] WriteDataM,
             input [DataAddrW +1 : 2] ALU_ResultM,
             output reg [31:0] ReadDataW);

reg [31:0] mem [0:(1<<(DataAddrW)) -1];

always @ (posedge clk)
begin
if (MemWriteM) mem[ALU_ResultM] <= WriteDataM;

else ReadDataW <= mem[ALU_ResultM];
end


endmodule
