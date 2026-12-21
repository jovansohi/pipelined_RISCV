module ALU(ALU_Result, Z, SRCA, SRCB, ALU_Control);
    output Z;
    output reg [31:0] ALU_Result;
    input [31:0] SRCA, SRCB;
    input [3:0] ALU_Control;

    always @(*) begin
        case (ALU_Control)
            4'b0000: ALU_Result = SRCA + SRCB; // ADD
            4'b0001: ALU_Result = SRCA << SRCB[4:0]; // SLL
            4'b0010: ALU_Result = ($signed(SRCA) < $signed(SRCB)) ? 32'b1: 32'b0; // SLT
            4'b0011: ALU_Result = (SRCA < SRCB) ? 32'b1 : 32'b0; // SLTU
            4'b0100: ALU_Result = SRCA ^ SRCB; // XOR
            4'b0101: ALU_Result = SRCA >> SRCB[4:0]; // SRL
            4'b0110: ALU_Result = SRCA | SRCB; //OR
            4'b0111: ALU_Result = SRCA & SRCB; //AND
            4'b1000: ALU_Result = SRCA - SRCB; //SUB
            4'b1101: ALU_Result = ($signed(SRCA)) >>> SRCB[4:0]; //SRA
            default: ALU_Result = 32'b0; // Default case
        endcase
    end

    assign Z = (ALU_Result == 0);
    
endmodule
