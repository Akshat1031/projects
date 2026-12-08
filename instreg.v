module instreg(
    input clk,rst,irload,irwr,
    input [7:0] bin,
    output [3:0] opcode,
    output [3:0] oprand
);

reg[7:0] store;
always @(posedge clk) begin
    if (rst) begin
        store <= 8'b0;
    end
    else if (!irload) begin
        store <= bin;
    end
end
assign oprand = irwr ? store[3:0] : 4'bzzzz;
assign opcode = store[7:4];

endmodule
