`timescale 1ns/1ps

module up_counter_tb;

    reg clk;
    reg reset;
    reg en;
    wire [3:0] count;

    
    up_counter uut (
        .clk(clk),
        .reset(reset),
        .en(en),
        .count(count)
    );

    
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        
        $dumpfile("counter.vcd");
        $dumpvars(0, up_counter_tb);
        reset = 1;
        en = 0;
        #20;
        reset = 0;
        en = 1;
      #100;
        en = 0;
        #40;
        en = 1;
        #60;

        
        $finish;
    end

endmodule
