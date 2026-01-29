`timescale 1ns/1ps

module up_counters_tb;

    reg clk;
    reg rst_n;
    reg en;
    
    wire [3:0] trigger;
    wire [7:0] count;

    up_counter #(.count_max(8'd10)) dut (
        .clk(clk),
        .rst_n(rst_n),
        .en(en),
        
        .count(count),
        .trigger(trigger)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, up_counters_tb);

        // 1) Start in reset
        rst_n = 0;
        en    = 0;
        

        // 2) Hold reset for a few clocks
        #20;

        // 3) Release reset
        rst_n = 1;

        // 4) Enable counting
        #10;
        en = 1;

        // 5) Let it count
        #100;

        // 6) Disable enable (should hold value)
        en = 0;
        #40;

        // 7) Enable again
        en = 1;
        #60;

        $finish;
    end

endmodule
