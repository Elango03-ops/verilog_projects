`timescale 1ns/1ps
module demux_1to8_tb;
reg a;
reg [2:0] sel;
wire [7:0] y;
demux_1to8 dut(
    .a(a),
    .sel(sel),
    .y(y));


    initial begin

       $dumpfile("demux_1to8.vcd");
       $dumpvars(0, demux_1to8_tb);
       a = 0;
       sel = 3'b000; #10;
       a = 1;        #10;

       a = 0;
       sel = 3'b001; #10;
       a = 1;        #10;

       a = 0;
       sel = 3'b010; #10;
       a = 1;        #10;

       a = 0;
       sel = 3'b011; #10;
       a = 1;        #10;

       a = 0;
       sel = 3'b100; #10;
       a = 1;        #10;

       a = 0;
       sel = 3'b101; #10;
       a = 1;        #10;

       a = 0;
       sel = 3'b110; #10;
       a = 1;        #10;

       a = 0;
       sel = 3'b111; #10;
       a = 1;        #10;
       $finish;
    end
endmodule
        



