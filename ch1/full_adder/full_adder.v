module full_adder (
    input wire a,
    input wire b,
    input wire c_in,

    output wire c_out,
    output wire s
);
    //外から見えない配線は括弧の外に置く
    wire c1; //括弧の外は , ではなく ;
    wire s1;

    wire c2;


    assign c1 = a & b;
    assign s1 = a ^ b;
    
    assign c2 = s1 & c_in;
    assign s = s1 ^ c_in;

    assign c_out = c1 | c2;

endmodule