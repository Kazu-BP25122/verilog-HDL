module tb_half_adder;
    reg a, b;
    wire s, c;
    integer i;

    half_adder dut (.a(a), .b(b), .s(s), .c(c));

    initial begin
        $display(" a b | c s");
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i;
            #10;
            $display(" %b %b | %b %b", a, b, c, s);
        end
        $finish;
    end
endmodule