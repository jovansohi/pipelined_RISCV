module Control_Unit(RegWriteD, ResultSrcD, MemWriteD, JumpD, ALUSrcD, ImmSrcD, ALU_OpD, branchD, opcode);
input [6:0] opcode;
output reg RegWriteD, MemWriteD, JumpD, BranchD, ALUSrcD;
output reg [1:0] ImmSrcD, ResultSrcD;

always @(*)
begin
    
case(opcode)
default: begin
RegWriteD = 0; MemWriteD = 0; JumpD = 0; BranchD = 0; ALUSrcD = 0; ImmSrD = 0; ResultSrcD = 0; ALU_OpD = 00;
end

7'b0000011: begin
RegWriteD = 1; MemWriteD = 0; JumpD = 0; BranchD = 0;, ALUSrcD = 1; Immsrc = 00; ResultSrcD = 01; ALU_OpD = 00; //LW
end

7'b0100011: begin
    RegWriteD = 0; MemWriteD = 1; JumpD = 0; BranchD = 0, ALUSrcD = 1; Immsrc = 01; ALU_OpD = 00; // SW
end

7'b0110011: begin
    RegWriteD = 1; MemWriteD = 0; JumpD = 0; BranchD = 0, ALUSrcD = 0; ALU_OpD = 10; // R type
end

7'b1100011: begin
    RegWriteD = 0; MemWriteD = 0; JumpD = 0; BranchD = 1, ALUSrcD = 0; Immsrc = 10; ALU_OpD = 01; // B Type
end

7'b1100011: begin
    RegWriteD = 1; MemWriteD = 0; JumpD = 0; BranchD = 1, ALUSrcD = 1; Immsrc = 00; ALU_OpD = 11; // I Type
end
endcase
end
endmodule

