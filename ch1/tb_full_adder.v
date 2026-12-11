module tb_full_adder;
    reg a, b, c_in;
    wire s, c_out;
    integer i;

    full_adder dut (.a(a), .b(b), .c_in(c_in), .s(s), .c_out(c_out));

    initial begin
        $display(" a b c_in | c_out s");
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, c_in} = i;
            #10;
            $display(" %b %b %b | %b %b", a, b, c_in, c_out, s);
        end
        $finish;
    end
endmodule