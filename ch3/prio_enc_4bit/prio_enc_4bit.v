module prio_enc_4bit (
    input wire [3:0] req,
    output reg [1:0] idx,
    output wire valid //assignで代入するならwire
);

    assign valid = |req;

    always @(*) begin
        idx = 2'b00; //規定値を入れてラッチの生成を防ぐ
        if (req[3]) idx = 2'b11;
        else if (req[2]) idx = 2'b10;
        else if (req[1]) idx = 2'b01;
        else if (req[0]) idx = 2'b00;
    end
    
endmodule
