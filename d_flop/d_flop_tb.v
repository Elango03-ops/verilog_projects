`timescale 1ns/1ps
module d_flop_tb;
reg d;
reg clk;
reg rst;
wire q;
d_flop dut(
    .d(d),
    .rst(rst),
    .clk(clk),
    .q(q)
);
initial clk=0;
always #5 clk=~clk;
initial begin
    $dumpfile("d_flop.vcd");
    $dumpvars(0,d_flop_tb);
    d=0;
    rst=1;
    #15;
    rst=0;
    d=1;
    #25;
    d=0;
    #17;
    rst=0;
    #12;
    $finish;
end
endmodule

