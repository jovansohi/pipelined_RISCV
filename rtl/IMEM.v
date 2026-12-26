module IMEM
#(parameter initfile = "program.hex",
    parameter ImemAddrW = 14)
    (input clk, stallD, flushD,
    input [ImemAddrW + 1:2] ImemAddressF,
    output reg [31:0] InstrD);

reg [31:0] mem [0:(1<<(ImemAddrW)) -1];
initial $readmemh(initfile, mem);

always @(posedge clk)
begin
    if (flushD)
    InstrD <= 32'h00000013;
    
    else if (stallD)
    InstrD <= InstrD;
    
    else 
    InstrD <= mem[ImemAddressF];
end
endmodule
