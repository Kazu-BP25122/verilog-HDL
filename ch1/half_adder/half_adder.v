
module half_adder (
    input wire a,
    input wire b,
    output wire s, //1の位
    output wire c  //繰り上げ
);
    assign s = a ^ b;
    assign c = a & b;
endmodule