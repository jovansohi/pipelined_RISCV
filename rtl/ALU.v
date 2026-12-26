module ALU(output reg [31:0] ALU_ResultE,
    output ZEROE, 
    input [31:0] SRCAE, SRCBE, 
    input [3:0] ALU_ControlE);
   
 
    always @(*) begin
        case (ALU_ControlE)
            4'b0000: ALU_ResultE = SRCAE + SRCBE; // ADD
            4'b0001: ALU_ResultE = SRCAE << SRCBE[4:0]; // SLL
            4'b0010: ALU_ResultE = ($signed(SRCAE) < $signed(SRCBE)) ? 32'b1: 32'b0; // SLT
            4'b0011: ALU_ResultE = (SRCAE < SRCBE) ? 32'b1 : 32'b0; // SLTU
            4'b0100: ALU_ResultE = SRCAE ^ SRCBE; // XOR
            4'b0101: ALU_ResultE = SRCAE >> SRCBE[4:0]; // SRL
            4'b0110: ALU_ResultE = SRCAE | SRCBE; //OR
            4'b0111: ALU_ResultE = SRCAE & SRCBE; //AND
            4'b1000: ALU_ResultE = SRCAE - SRCBE; //SUB
            4'b1101: ALU_ResultE = ($signed(SRCAE)) >>> SRCBE[4:0]; //SRA
            default: ALU_ResultE = 32'b0; // Default case
        endcase
    end

    assign ZEROE = (ALU_ResultE == 0);

endmodule
