module Control_Unit(RegWriteD, ResultSrcD, MemWriteD, JumpD, BranchD, ALUSrcAD, ALUSrcBD,
                    ImmSrcD, ALU_OpD, PCTargetSrcD, opcodeD);
    input  [6:0] opcodeD;
    output reg RegWriteD, MemWriteD, JumpD, BranchD, ALUSrcBD, PCTargetSrcD;
    output reg [1:0] ResultSrcD, ALU_OpD, ALUSrcAD;
    output reg [2:0] ImmSrcD;

    always @(*) begin
        // Defaults: every signal "off" (no latches)
        RegWriteD = 1'b0; MemWriteD = 1'b0; JumpD = 1'b0; BranchD = 1'b0;
        ALUSrcAD = 2'b00; ALUSrcBD = 1'b0; ImmSrcD = 3'b000; ResultSrcD = 2'b00;
        ALU_OpD = 2'b00; PCTargetSrcD = 1'b0;

        case (opcodeD)
            7'b0000011: begin // LW
                RegWriteD = 1'b1; ALUSrcBD = 1'b1; ImmSrcD = 3'b000; ResultSrcD = 2'b01;
            end
            7'b0100011: begin // SW
                MemWriteD = 1'b1; ALUSrcBD = 1'b1; ImmSrcD = 3'b001;
            end
            7'b0110011: begin // R-type
                RegWriteD = 1'b1; ALU_OpD = 2'b10;
            end
            7'b1100011: begin // Branch
                BranchD = 1'b1; ImmSrcD = 3'b010; ALU_OpD = 2'b01;
            end
            7'b0010011: begin // I-type ALU
                RegWriteD = 1'b1; ALUSrcBD = 1'b1; ImmSrcD = 3'b000; ALU_OpD = 2'b11;
            end
            7'b1101111: begin // JAL
                RegWriteD = 1'b1; JumpD = 1'b1; ImmSrcD = 3'b011; ResultSrcD = 2'b10;
                PCTargetSrcD = 1'b0;
            end
            7'b1100111: begin // JALR
                RegWriteD = 1'b1; JumpD = 1'b1; ALUSrcBD = 1'b1; ImmSrcD = 3'b000;
                ResultSrcD = 2'b10; PCTargetSrcD = 1'b1;
            end
            7'b0110111: begin // LUI
                RegWriteD = 1'b1; ALUSrcAD = 2'b10; ALUSrcBD = 1'b1; ImmSrcD = 3'b100;
            end
            7'b0010111: begin // AUIPC
                RegWriteD = 1'b1; ALUSrcAD = 2'b01; ALUSrcBD = 1'b1; ImmSrcD = 3'b100;
            end
            default: ; 
        endcase
    end
endmodule
