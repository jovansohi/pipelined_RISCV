`timescale 1ns / 1ps

module ALU_Decoder_tb;

reg [1:0] ALU_OpD;
reg [2:0] funct3;
reg [6:0] funct7;
wire [3:0] ALU_ControlD;
integer errors;

ALU_Decoder UUT(.ALU_OpD(ALU_OpD), .funct3(funct3), .funct7(funct7), .ALU_ControlD(ALU_ControlD));

task check(input [1:0] ALU_Op, input [2:0] f3, input f7_5, input [3:0] expected);
begin
    ALU_OpD = ALU_Op; funct3 = f3; funct7 = {1'b0, f7_5, 5'b0};
    #10;
    if (ALU_ControlD !== expected) begin
        errors = errors + 1;
        $display("Fail: ALU_Op=%b f3=%b f7_5=%b | ALU_Control=%b expected=%b", ALU_Op, f3, f7_5, ALU_ControlD, expected);
    end
    else
        $display("Pass: ALU_Op=%b f3=%b f7_5=%b | ALU_Control=%b", ALU_Op, f3, f7_5, ALU_ControlD);
end
endtask

initial begin 
    errors = 0;
    $dumpfile("ALU_Decoder_tb.vcd");
    $dumpvars(0, ALU_Decoder_tb);
     // ALU_OPD,   f3, f7[5],  expected
     //alwyas add operations, load and store words, or junk bits
    check(2'b00, 3'b010, 1'b0, 4'b0000); // lw, sw
    check(2'b00, 3'b111, 1'b1, 4'b0000); // junk bits

    //Brnach operations
    check(2'b01, 3'b000, 1'b0, 4'b1000); // beq  -> SUB
    check(2'b01, 3'b001, 1'b0, 4'b1000); // bne  -> SUB
    check(2'b01, 3'b100, 1'b0, 4'b0010); // blt  -> SLT
    check(2'b01, 3'b101, 1'b0, 4'b0010); // bge  -> SLT
    check(2'b01, 3'b110, 1'b0, 4'b0011); // bltu -> SLTU
    check(2'b01, 3'b111, 1'b0, 4'b0011); // bgeu -> SLTU
    check(2'b01, 3'b000, 1'b1, 4'b1000); // beq,  f7_5 = 1
    check(2'b01, 3'b001, 1'b1, 4'b1000); // bne,  f7_5 = 1
    check(2'b01, 3'b100, 1'b1, 4'b0010); // blt,  f7_5 = 1
    check(2'b01, 3'b101, 1'b1, 4'b0010); // bge,  f7_5 = 1
    check(2'b01, 3'b110, 1'b1, 4'b0011); // bltu, f7_5 = 1
    check(2'b01, 3'b111, 1'b1, 4'b0011); // bgeu, f7_5 = 1
    check(2'b01, 3'b010, 1'b0, 4'b0000); // not a real branch -> default
    check(2'b01, 3'b011, 1'b0, 4'b0000); // not a real branch -> default

    //R Type
    check(2'b10, 3'b000, 1'b0, 4'b0000); // add
    check(2'b10, 3'b000, 1'b1, 4'b1000); // sub
    check(2'b10, 3'b001, 1'b0, 4'b0001); // sll
    check(2'b10, 3'b010, 1'b0, 4'b0010); // slt
    check(2'b10, 3'b011, 1'b0, 4'b0011); // sltu
    check(2'b10, 3'b100, 1'b0, 4'b0100); // xor
    check(2'b10, 3'b101, 1'b0, 4'b0101); // srl
    check(2'b10, 3'b101, 1'b1, 4'b1101); // sra
    check(2'b10, 3'b110, 1'b0, 4'b0110); // or
    check(2'b10, 3'b111, 1'b0, 4'b0111); // and

    //I Type
    check(2'b11, 3'b000, 1'b0, 4'b0000); // addi
    check(2'b11, 3'b000, 1'b1, 4'b0000); // addi with bit 30 = 1, must NOT become SUB
    check(2'b11, 3'b001, 1'b0, 4'b0001); // slli
    check(2'b11, 3'b010, 1'b0, 4'b0010); // slti
    check(2'b11, 3'b010, 1'b1, 4'b0010); // slti,  bit 30 = 1
    check(2'b11, 3'b011, 1'b0, 4'b0011); // sltiu
    check(2'b11, 3'b011, 1'b1, 4'b0011); // sltiu, bit 30 = 1
    check(2'b11, 3'b100, 1'b0, 4'b0100); // xori
    check(2'b11, 3'b100, 1'b1, 4'b0100); // xori,  bit 30 = 1
    check(2'b11, 3'b101, 1'b0, 4'b0101); // srli
    check(2'b11, 3'b101, 1'b1, 4'b1101); // srai
    check(2'b11, 3'b110, 1'b0, 4'b0110); // ori
    check(2'b11, 3'b110, 1'b1, 4'b0110); // ori,   bit 30 = 1
    check(2'b11, 3'b111, 1'b0, 4'b0111); // andi
    check(2'b11, 3'b111, 1'b1, 4'b0111); // andi,  bit 30 = 1

    if (errors == 0) $display("All Tests Passed");
    else $display ("%0d tests failed", errors);
    $finish;
end
endmodule
