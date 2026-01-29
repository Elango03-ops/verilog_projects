// tb_mux_4.v
`timescale 1ns/1ps

module tb_mux_4to1;    

    reg a, b, c, d;
    reg [1:0] sel;
    wire y;

    
    mux_4to1 dut (
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("mux.vcd");
        $dumpvars(0, tb_mux_4to1);

        // pattern 1
        a = 1; b = 0; c = 0; d = 1;
        sel = 2'b00; #5;
        sel = 2'b01; #5;
        sel = 2'b10; #5;
        sel = 2'b11; #5;

        
        $finish;
    end

endmodule
