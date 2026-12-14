module tb_adder_4bit;
    //regはinitialやalwaysの中で代入する値
    reg [3:0] a, b;
    reg c_in;
    //wireは他のモジュールの出力
    wire [3:0] s;
    wire c_out;

    adder_4bit dut (.a(a), .b(b), .c_in(c_in), .s(s), .c_out(c_out));

    initial begin
        $display(" a b c_in | c_out s");
        a = 4'b0100;
        b = 4'b1001;
        c_in = 1'b0;
        #10;
        $display(" %b %b %b | %b %b", a, b, c_in, c_out, s);
        $finish;
    end
endmodule