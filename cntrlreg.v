module cntrlreg(
    input clr, clk,
    input [3:0] opcode,
    output reg pcinc, pcwr, marload, ramwr, irload, irwr, accload, accwr, op, aluwr, bload, oload
);
localparam op_lda = 4'b0000 ;
localparam op_add = 4'b0001 ;
localparam op_sub = 4'b0010 ;
localparam op_out = 4'b1110 ;
localparam op_halt = 4'b1111 ;

localparam T1 = 6'b000001;
localparam T2 = 6'b000010;
localparam T3 = 6'b000100;
localparam T4 = 6'b001000;
localparam T5 = 6'b010000;
localparam T6 = 6'b100000;

reg [5:0] state;

always @(posedge clk) begin
    if (clr) begin
        state <= T1;
    end
    else if (opcode == op_halt && state == T4) begin
        state <= state;
    end
    else begin
        state <= {state[4:0],state[5]};
    end
end

always @(*) begin
    {pcinc, pcwr, marload, ramwr, irload, irwr, accload, accwr, op, aluwr, bload, oload} = 12'b001010100011;
    case(state)
        T1: begin
            pcwr = 1'b1;
            marload = 1'b0;
        end
        T2: begin
            pcinc = 1'b1;
        end
        T3: begin
            ramwr = 1'b1;
            irload = 1'b0;
        end

        T4: begin
             case(opcode)
                op_lda, op_add, op_sub: begin
                    irwr = 1'b1;
                    marload = 1'b0;
                end
                op_out: begin
                    accwr = 1'b1;
                    oload = 1'b0;
                end
                default : ;
             endcase
        end
        T5: begin
            case (opcode)
                op_lda:begin
                    ramwr = 1'b1;
                    accload = 1'b0;
                end
                op_add, op_sub: begin
                    ramwr = 1'b1;
                    bload = 1'b0;
                end
                default:;
            endcase
        end

        T6: begin
            case(opcode)
                op_add:begin
                    op = 1'b0;
                    aluwr = 1'b1;
                    accload = 1'b0;
                end
                op_sub:begin
                    op = 1'b1;
                    aluwr = 1'b1;
                    accload = 1'b0;
                end
                default: ;
            endcase
        end
        default: ;
    endcase
end

endmodule
