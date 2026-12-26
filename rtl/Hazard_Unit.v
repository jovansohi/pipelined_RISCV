module Hazard_Unit(output reg stallD, stallF, flushE, flushD, 
                   output reg [1:0] forwardAE, forwardBE, 
                   input [4:0] A1D, A2D, A1E, A2E, A3E, A3M, A3WB, 
                   input PCSrcE, RegWriteM, RegWriteWB, ResultSrcE0);

    reg lwstall;

        always @(*)
        begin
        if (((A1E == A3M) & RegWriteM) & A1E != 0) forwardAE = 2'b10;
        else if (((A1E == A3WB) & RegWriteWB) & A1E != 0) forwardAE = 2'b01;
        else forwardAE = 2'b00;

        if (((A2E == A3M) & RegWriteM) & A2E != 0) forwardBE = 2'b10;
        else if (((A2E == A3WB) & RegWriteWB) & A2E != 0) forwardBE = 2'b01;
        else forwardBE = 2'b00;

        lwstall = ResultSrcE0 & ((A1D == A3E) | (A2D == A3E));
        stallF = lwstall;
        stallD = lwstall;

        flushD = PCSrcE;
        flushE = PCSrcE | lwstall;
        end


endmodule
