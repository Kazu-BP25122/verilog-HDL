module adder_Nbit #(
    //parameterで定数引数を定義(ここで書いた値はデフォルト値になる)
    parameter N = 8 //ビット幅
)(
    input wire [N-1:0] a, b,
    input wire c_in,

    output wire [N-1:0] s,
    output wire c_out
);

    wire [N:0] c; //0番がc_in, N番がc_out

    assign c[0] = c_in; //adder_Nbitのc_inをc[0]に繋ぐ


    genvar i; //generateのforループ専用のループ変数
    generate
        for(i = 0; i < N; i = i + 1) begin : stage
            full_adder fa(.a(a[i]), .b(b[i]), .c_in(c[i]), .s(s[i]), .c_out(c[i+1])); //1段分
        end
    endgenerate

    assign c_out = c[N];

endmodule