`timescale 1ns/1ps

module decoder_3to8_tb;
    reg  [2:0] a;
    reg        en;
    wire [7:0] y;
    integer i;

    decoder_3to8 dut (
        .d(a),
        .en(en),
        .y(y)
    );

    initial begin
        $dumpfile("decoder_3to8.vcd");
        $dumpvars(0, decoder_3to8_tb);

        en = 0;
        #5;
        en = 1;

        for (i = 0; i < 8; i = i + 1) begin
            a = i[2:0];
            #5;
        end

        #5;
        $finish;
    end
endmodule


