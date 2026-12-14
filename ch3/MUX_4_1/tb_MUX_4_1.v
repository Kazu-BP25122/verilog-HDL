module tb_MUX_4_1;
    reg [7:0] d0, d1, d2, d3;
    reg [1:0] sel;

    wire [7:0] y;

    integer i;

    MUX_4_1 dut(.d0(d0), .d1(d1), .d2(d2), .d3(d3), .sel(sel), .y(y));

    initial begin
        $display(" sel | y ");
        d0 = 8'b0000_0011;
        d1 = 8'b0000_1100;
        d2 = 8'b0011_0000;
        d3 = 8'b1100_0000;

        for (i = 0; i < 4; i = i + 1) begin
            sel = i;
            #10;
            $display(" %b | %b", sel, y);
        end
        $finish;
    end

endmodule