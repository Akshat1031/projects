module opreg(input clk, rst, oload, input [7:0] bin, output [7:0] disp);
reg [7:0] store;
always @(posedge clk) begin
    if (rst) begin
        store <= 8'b0;
    end
    else if (!oload) begin
        store <= bin;
    end
end
assign disp = store;
endmodule
