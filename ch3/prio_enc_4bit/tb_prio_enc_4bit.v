module tb_prio_enc_4bit;
    //initial内で代入するからreg
    reg [3:0] req;

    //回路の出力はwire
    wire [1:0] idx; 
    wire valid;

    integer i;

    prio_enc_4bit dut(.req(req), .idx(idx), .valid(valid));

    initial begin
        $display(" req | idx | valid ");
        for (i = 0; i < 16; i = i + 1) begin
            req = i;
            #10;
            $display(" %b | %d | %b ", req, idx, valid);
        end
        $finish;
    end

endmodule