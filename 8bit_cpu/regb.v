module regb(input bload, rst, clk, input [7:0] bin, output [7:0] aluin);
    reg [7:0] store;
    always @(posedge clk) begin
        if (rst) begin
            store <= 8'h0;
        end
        else if (!bload) begin
            store <= bin;
        end
    end
    assign aluin = store;
endmodule
