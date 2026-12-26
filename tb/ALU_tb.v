`timescale 1ns / 1ps

module ALU_tb;

reg  [31:0] SRCA, SRCB;
reg  [3:0]  ALUC;
wire [31:0] Result;
wire        Zero;
integer     errors;

ALU uut (.SRCAE(SRCA), .SRCBE(SRCB), .ALU_ControlE(ALUC),
         .ZEROE(Zero), .ALU_ResultE(Result));

localparam ADD  = 4'b0000;
localparam SLL  = 4'b0001;
localparam SLT  = 4'b0010; //
localparam SLTU = 4'b0011;
localparam XOR  = 4'b0100;
localparam SRL  = 4'b0101;
localparam OR   = 4'b0110;
localparam AND  = 4'b0111;
localparam SUB  = 4'b1000;
localparam SRA  = 4'b1101;

// Applies one test, waits, then compares Result and Zero with what they should be
task check(input [3:0] op, input [31:0] a, input [31:0] b, input [31:0] expected);
begin
    ALUC = op; SRCA = a; SRCB = b;
    #10;
    if (Result !== expected || Zero !== (expected == 32'd0)) begin
        errors = errors + 1;
        $display("FAIL: ALUC=%b A=%h B=%h | Result=%h expected=%h | Zero=%b",
                 op, a, b, Result, expected, Zero);
    end
    else
        $display("pass: ALUC=%b A=%h B=%h | Result=%h | Zero=%b", op, a, b, Result, Zero);
end
endtask

initial begin
    errors = 0;
    $dumpfile("ALU_tb.vcd");
    $dumpvars(0, ALU_tb);

    //    op    A             B             expected
    check(ADD,  32'd0,        32'd0,        32'd0);
    check(SUB,  32'd5,        32'd5,        32'd0);
    check(ADD,  32'd5,        32'd5,        32'd10);
    check(SLL,  32'd1,        32'd2,        32'd4);
    check(SLT,  32'd8,        32'd8,        32'd0);
    check(SLT,  32'd7,        32'd8,        32'd1);
    check(SLTU, 32'd7,        32'd8,        32'd1);
    check(SLT,  32'h10000000, 32'h00000001, 32'd0);
    check(SLTU, 32'h10000000, 32'h00000001, 32'd0);
    check(XOR,  32'h10000000, 32'h00000001, 32'h10000001);
    check(XOR,  32'h00000001, 32'h00000001, 32'd0);
    check(SRL,  32'd4,        32'd1,        32'd2);
    check(AND,  32'd4,        32'd1,        32'd0);
    check(AND,  32'd4,        32'd4,        32'd4);
    check(AND,  32'hAAAAAAAA, 32'h55555555, 32'd0);
    check(SUB,  32'd99,       32'd54,       32'd45);
    check(OR,   32'hAAAAAAAA, 32'h55555555, 32'hFFFFFFFF);
    check(OR,   32'd7,        32'd8,        32'd15);
    check(SRA,  32'd4,        32'd1,        32'd2);
    check(SRA,  32'h80000000, 32'd4,        32'hF8000000);
    check(4'b1010, 32'd4,     32'd1,        32'd0);        // unused code

    
    check(SLT,  32'hFFFFFFFF, 32'd1,        32'd1);        // -1 < 1 signed
    check(SLTU, 32'hFFFFFFFF, 32'd1,        32'd0);        // but huge unsigned
    check(SLT,  32'd5,        32'd16,       32'd1);        // your old [4:0] bug
    check(SRL,  32'h80000000, 32'd4,        32'h08000000); // fills with 0s, unlike SRA
    check(SLL,  32'd1,        32'd33,       32'd2);        // 33 acts like 1
    check(ADD,  32'h7FFFFFFF, 32'd1,        32'h80000000); // wraps around

    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("%0d TESTS FAILED", errors);
    $finish;
end
endmodule