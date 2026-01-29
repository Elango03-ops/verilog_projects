`timescale 1ns/1ps

module mod10_counter_tb;

    reg clk;
    reg reset;
    reg en;
    wire [3:0] count;
    wire tc;

    mod10_counter_with_tc uut (
        .clk(clk),
        .reset(reset),
        .en(en),
        .count(count),
        .tc(tc)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("mod10_tc.vcd");
        $dumpvars(0, mod10_counter_tb);

        reset = 1;
        en = 0;
        #20;
        reset = 0;
        en = 1;

        #200;
        en = 0;

        #50;
        $finish;
    end

endmodule
