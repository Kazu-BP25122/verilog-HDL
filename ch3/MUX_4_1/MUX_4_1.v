module MUX_4_1 (
    input wire [1:0] sel,
    input wire [7:0] d0, d1, d2, d3,
    output reg [7:0] y //alwaysの中で代入する信号はreg
);

    always @(*) begin
        case (sel)
            2'b00: y = d0;
            2'b01: y = d1;
            2'b10: y = d2; 
            default: y = d3;
        endcase
    end

endmodule