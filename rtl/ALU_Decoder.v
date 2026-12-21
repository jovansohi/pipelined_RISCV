module ALU_Decoder(ALU_Control, ALU_Op, funct3, funct7);
input [6:0] funct7;
input [1:0] ALU_Op;
input [2:0] funct3;
output reg [3:0] ALU_Control;

always @(*)
case(ALU_Op)
 2'b00 : ALU_Control = 4'b0000; //LW, SW

 2'b01 : case(funct3)
         3'b000: ALU_Control = 4'b1000;
         3'b001: ALU_Control = 4'b1000;
         3'b100: ALU_Control = 4'b0010;
         3'b101: ALU_Control = 4'b0010;
         3'b110: ALU_Control = 4'b0011;
         3'b111: ALU_Control = 4'b0011;
         default: ALU_Control = 4'b0000;
 endcase

 2'b10 : ALU_Control = {funct7[5], funct3};

 2'b11 :  ALU_Control = (funct3 == 3'b101) ? {funct7[5], funct3} : {1'b0, funct3};
 default: ALU_Control = 4'b0000;
              
endcase
endmodule
