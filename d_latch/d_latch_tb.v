`timescale 1ns/1ps
module d_latch_tb;

    reg d;
    reg en;
    wire q;

    
    d_latch dut(
        .d(d),
        .en(en),
        .q(q)
    );
    initial begin
        $dumpfile("d_latch.vcd");
        $dumpvars(0, d_latch_tb);
    end


    initial begin
        
        d  = 0;
        en = 0;
        #10 d = 1;       
        #10 d = 0;
        #10 en = 1;      
        #10 d = 1;        
        #10 d = 0;      

        
        #10 en = 0;      
        #10 d = 1;       

        #20 $finish;
    end

endmodule
