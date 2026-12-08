module alu(input aluwr, clk, op, input [7:0] ain, bin, output[7:0] bout);
    assign bout = (!aluwr) ? 8'bzzzzzzzz :
    (!op) ? (ain + bin) : (ain - bin) ;
endmodule
