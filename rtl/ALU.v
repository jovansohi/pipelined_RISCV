module ALU(ALU_ResultM, ZEROE, SRCAE, SRCBE, ALU_ControlE);
    output ZEROE;
    output reg [31:0] ALU_ResultM;
    input [31:0] SRCAE, SRCBE;
    input [3:0] ALU_ControlE;

    always @(*) begin
        case (ALU_ControlE)
            4'b0000: ALU_ResultM= = SRCAE + SRCBE; // ADD
            4'b0001: ALU_ResultM = SRCAE << SRCBE[4:0]; // SLL
            4'b0010: ALU_ResultM = ($signed(SRCAE) < $signed(SRCBE)) ? 32'b1: 32'b0; // SLT
            4'b0011: ALU_ResultM = (SRCAE < SRCBE) ? 32'b1 : 32'b0; // SLTU
            4'b0100: ALU_ResultM = SRCAE ^ SRCBE; // XOR
            4'b0101: ALU_ResultM = SRCAE >> SRCBE[4:0]; // SRL
            4'b0110: ALU_ResultM = SRCAE | SRCBE; //OR
            4'b0111: ALU_ResultM = SRCAE & SRCBE; //AND
            4'b1000: ALU_ResultM = SRCAE - SRCBE; //SUB
            4'b1101: ALU_ResultM = ($signed(SRCAE)) >>> SRCBE[4:0]; //SRA
            default: ALU_ResultM = 32'b0; // Default case
        endcase
    end

    assign ZEROE = (ALU_ResultM == 0);

endmodule
