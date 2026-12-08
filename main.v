`include "accumalator.v"
`include "alu.v"
`include "cntrlreg.v"
`include "instreg.v"
`include "ipmar.v"
`include "opreg.v"
`include "pc.v"
`include "ram.v"
`include "regb.v"

module main (
    input clk, rst, prog, wp,
    input [3:0] progadd,
    input [7:0] progdata,
    output [7:0] disp
);
    wire [7:0] bus;
    wire [7:0] a_aluin, b_aluin, data;
    wire [3:0] opcode, addr;
    wire pcinc, pcwr, marload, ramwr, irload, irwr;
    wire accload, accwr, op, aluwr, bload, oload;

    accumalator registera (
        .accload   (accload),
        .accwr  (accwr),
        .rst    (rst),
        .clk    (clk),
        .bin    (bus),
        .bout   (bus),
        .aluin  (a_aluin)
    );

    regb registerb (
        .bload (bload),
        .rst   (rst),
        .clk   (clk),
        .bin   (bus),
        .aluin (b_aluin)
    );

    alu alu1 (
        .aluwr (aluwr),
        .clk   (clk),
        .op    (op),
        .ain   (a_aluin),
        .bin   (b_aluin),
        .bout  (bus)
    );

    cntrlreg control (
        .clr     (rst),
        .clk     (clk),
        .opcode  (opcode),
        .pcinc   (pcinc),
        .pcwr    (pcwr),
        .marload (marload),
        .ramwr   (ramwr),
        .irload  (irload),
        .irwr    (irwr),
        .accload (accload),
        .accwr   (accwr),
        .op      (op),
        .aluwr   (aluwr),
        .bload   (bload),
        .oload   (oload)
    );

    instreg ir (
        .clk    (clk),
        .rst    (rst),
        .irload (irload),
        .irwr   (irwr),
        .bin    (bus),
        .opcode (opcode),
        .oprand (bus[3:0])
    );

    ipmar ip (
        .clk      (clk),
        .rst      (rst),
        .marload  (marload),
        .prog     (prog),
        .bin      (bus[3:0]),
        .progadd  (progadd),
        .progdata (progdata),
        .rout     (addr),
        .data     (data)
    );

    opreg op_out (
        .clk  (clk),
        .rst  (rst),
        .oload(oload),
        .bin  (bus),
        .disp (disp)
    );

    pc pc1 (
        .clk   (clk),
        .rst   (rst),
        .pcwr  (pcwr),
        .pcinc   (pcinc),
        .bout  (bus[3:0])
    );

    ram ram1 (
        .clk      (clk),
        .ramwr    (ramwr),
        .prog     (prog),
        .wp       (wp),
        .progdata (progdata),
        .addr     (addr),
        .bout     (bus)
    );
endmodule