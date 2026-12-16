module ALU #(parameter N = 16)(
    input wire [N-1:0] a, b,
    input wire [2:0] op,
    output reg [N-1:0] y,
    output wire zero
);
    //localparamは外から変更できない値
    //(parameterは引数で変更可)
    localparam OP_AND = 3'b000, OP_OR = 3'b001, OP_ADD = 3'b010,
               OP_XOR = 3'b011, OP_SUB = 3'b110, OP_SLT = 3'b111;

    always @(*) begin
        case(op)
            OP_AND: y = a & b;
            OP_OR : y = a | b;
            OP_ADD: y = a + b;
            OP_XOR: y = a ^ b;
            OP_SUB: y = a - b;
            OP_SLT: y = {{(N-1){1'b0}}, ($signed(a) < $signed(b))};
            default: y = {N{1'b0}};
        endcase
    end
    
    assign zero = (y == {N{1'b0}});

endmodule
