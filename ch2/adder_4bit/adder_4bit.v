module adder_4bit (
    input wire [3:0] a,
    input wire [3:0] b,
    input wire c_in,

    output wire [3:0] s,
    output wire c_out
);

    wire [3:0] c;
    full_adder fa_1(.a(a[0]), .b(b[0]), .c_in(c_in), .s(s[0]), .c_out(c[0]));
    full_adder fa_2(.a(a[1]), .b(b[1]), .c_in(c[0]), .s(s[1]), .c_out(c[1]));
    full_adder fa_3(.a(a[2]), .b(b[2]), .c_in(c[1]), .s(s[2]), .c_out(c[2]));
    full_adder fa_4(.a(a[3]), .b(b[3]), .c_in(c[2]), .s(s[3]), .c_out(c[3]));

    assign c_out = c[3];

endmodule