module pc(input clk, rst, pcwr, pcinc, output [3:0] bout);
    reg [3:0] count;
    always @(posedge clk ) begin
        if (rst) begin
            count <= 4'h0;
        end
        else if (pcinc) begin
            count <= count + 4'b0001;
        end
    end
    assign bout = (pcwr) ? count : 4'bzzzz;
endmodule
