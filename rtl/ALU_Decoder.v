module ALU_Decoder(ALU_ControlD, ALU_OpD, funct3, funct7);
input [6:0] funct7;
input [1:0] ALU_OpD;
input [2:0] funct3;
output reg [3:0] ALU_ControlD;

always @(*)
case(ALU_OpD)
 2'b00 : ALU_ControlD = 4'b0000; //LW, SW

 2'b01 : case(funct3) // B type
         3'b000: ALU_ControlD = 4'b1000;
         3'b001: ALU_ControlD = 4'b1000;
         3'b100: ALU_ControlD = 4'b0010;
         3'b101: ALU_ControlD = 4'b0010;
         3'b110: ALU_ControlD = 4'b0011;
         3'b111: ALU_ControlD = 4'b0011;
         default: ALU_ControlD = 4'b0000;
 endcase

 2'b10 : ALU_ControlD = {funct7[5], funct3}; //R type

 2'b11 :  ALU_ControlD = (funct3 == 3'b101) ? {funct7[5], funct3} : {1'b0, funct3}; // I type
 default: ALU_ControlD = 4'b0000;
              
endcase
endmodule
