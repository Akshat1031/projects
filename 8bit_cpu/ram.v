module ram(input clk, ramwr, prog, wp, input [7:0] progdata, input [3:0] addr, output [7:0] bout);
    reg [7:0] mem [0:15];
    initial begin
        $readmemh("program.hex", mem);
    end
    always @(posedge clk) begin
        if (wp) begin
            mem[addr] <= progdata;
       end
    end
    assign bout = (ramwr) ? mem[addr] : 8'bzzzzzzzz;
endmodule
