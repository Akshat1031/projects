module accumalator(input accload, accwr, rst, clk, input [7:0] bin, output [7:0] bout, aluin);
    reg [7:0] store;
    always @(posedge clk) begin
        if (rst) begin
            store <= 8'h0;
        end
       else if (!accload) begin
            store <= bin;
        end
    end
    assign bout = (accwr) ? store: 8'bzzzzzzzz;
    assign aluin = store;
endmodule
