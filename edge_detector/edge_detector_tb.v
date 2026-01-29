    module edge_detector_tb;
    reg signal_in;
    reg clk;
    reg rst_n;
    wire edge_out;

    edge_detector dut(
        .signal_in(signal_in),
        .clk(clk),
        .rst_n(rst_n),
        .edge_out(edge_out)
    );
    initial clk=0;
    always #5 clk= ~clk;

    initial begin 
        $dumpfile("edge_detector.vcd");
        $dumpvars(0,edge_detector_tb);

        rst_n=0;
        signal_in=0;

        #20
        rst_n=1;

        #25
        signal_in=1;

        #40
        rst_n=0;

        #40
        rst_n=1;

        #50
        $finish;
    end
    endmodule



