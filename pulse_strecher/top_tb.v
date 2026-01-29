module top_tb;
reg signal_in;
reg rst_n;
reg clk;
wire pulse_out;


parameter N=4;
integer high_cycles;



pulse_strecher dut (.signal_in(pulse_in),
         .rst_n(rst_n),
         .clk(clk),
         .pulse_out(pulse_out));


    initial clk=0;
    always #5 clk=~clk;
    initial begin


        $dumpfile("strecher.vcd");
        $dumpvars(0,top_tb);
       
        rst_n=0;
        signal_in=0;


        #20 rst_n=1;
        #20 signal_in=1;
        #15 signal_in=0;


    end


    always @(posedge clk) begin
        if(!rst_n) begin
            high_cycles=0;
        end
        else if (pulse_out) begin
            high_cycles=high_cycles+1;
        end
    end


    initial begin
    #200
      if(high_cycles==N) begin
        $display("PASS");
      end
      else begin
        $display("FAIL");
      end
      $finish;


    end
endmodule