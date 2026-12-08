module ipmar(
    input clk, rst, marload, prog,
    input [3:0] bin, progadd,
    input [7:0] progdata,
    output [3:0] rout,
    output [7:0] data
);

    reg [3:0] mar;
    always @(posedge clk) begin
        if (rst) begin
            mar <= 4'b0;
        end
        else if (!marload && !prog) begin
            mar <= bin[3:0];
        end
    end
    assign rout = !prog ? mar : progadd;
    assign data = prog ? progdata : 8'bzzzzzzzz;
endmodule
