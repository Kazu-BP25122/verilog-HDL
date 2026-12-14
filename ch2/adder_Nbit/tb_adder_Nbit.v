module tb_adder_Nbit;
    reg [15:0] a, b;
    reg c_in;

    wire [15:0] s;
    wire c_out;

    adder_Nbit #(.N(16)) dut (.a(a), .b(b), .c_in(c_in), .s(s), .c_out(c_out));

    initial begin
        $display(" a b c_in | c_out s");
        a = 16'b0100_1111_1110_0011;
        b = 16'b1001_1100_0011_1100;
        c_in = 1'b0;
        #10;
        $display(" %b %b %b | %b %b", a, b, c_in, c_out, s);
        $finish;
    end
endmodule