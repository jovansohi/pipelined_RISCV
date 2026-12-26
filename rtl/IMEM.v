module IMEM
#(parameter initfile = "program.hex",
    parameter ImemAddrW = 14)
    (input clk, stall_enableD,
    input [ImemAddrW + 1:2] ImemAddressF,
    output reg [31:0] InstrF);

reg [31:0] mem [0:(1<<(ImemAddrW)) -1];
initial $readmemh(initfile, mem);

always @(posedge clk)
begin
    if (stall_enableD)
    InstrF <= InstrF;
    else 
    InstrF <= mem[ImemAddressF];
end
endmodule
