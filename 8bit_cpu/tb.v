`timescale 1ns / 1ps
`include "main.v"

module tb;
    reg clk;
    reg rst;
    reg prog;
    reg wp;
    reg [3:0] progadd;
    reg [7:0] progdata;
    wire [7:0] disp;

    // Instantiate top-level CPU
    main uut (
        .clk      (clk),
        .rst      (rst),
        .prog     (prog),
        .wp       (wp),
        .progadd  (progadd),
        .progdata (progdata),
        .disp     (disp)
    );

    // 10 ns clock period (rising edges at 5, 15, 25... ns)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Helper task to write one byte into RAM during PROGRAM mode
    task write_ram;
        input [3:0] addr;
        input [7:0] data;
        begin
            progadd  = addr;
            progdata = data;
            #10;
        end
    endtask

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, tb);
        $monitor("t=%0t ns | rst=%b prog=%b | disp=%0d (0x%02h)", $time, rst, prog, disp, disp);

        // 1. Hold CPU in reset and enable PROGRAM mode
        rst      = 1'b1;
        prog     = 1'b1;
        wp       = 1'b1;
        progadd  = 4'h0;
        progdata = 8'h00;

        // 2. Load instructions (0x0 - 0x4)
        write_ram(4'h0, 8'h09); // LDA 0x9
        write_ram(4'h1, 8'h1A); // ADD 0xA
        write_ram(4'h2, 8'h2B); // SUB 0xB
        write_ram(4'h3, 8'hE0); // OUT
        write_ram(4'h4, 8'hF0); // HLT

        // 3. Load data operands (0x9 - 0xB)
        write_ram(4'h9, 8'h0F); // 15
        write_ram(4'hA, 8'h1B); // 27
        write_ram(4'hB, 8'h0C); // 12

        // 4. Switch to RUN mode and release reset after one clean clock edge
        wp       = 1'b0;
        prog     = 1'b0;
        progadd  = 4'h0;
        progdata = 8'h00;
        #10;
        rst      = 1'b0;

        // 5. Run for 35 clock cycles (5 instructions * 6 T-states + margin)
        #350;

        if (disp === 8'h1E) begin
            $display("PASS: disp = %0d (0x%02h)", disp, disp);
        end else begin
            $display("FAIL: expected 30 (0x1e), got %0d (0x%02h)", disp, disp);
        end

        $finish;
    end
endmodule