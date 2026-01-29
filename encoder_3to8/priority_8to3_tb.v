`timescale 1ns/1ps
module priority_encoder_tb;
reg [7:0] d;
wire [2:0] y;
wire v;

priority_encoder dut(
    .d(d),
    .y(y),
    .v(v)
);
initial begin
    $dumpfile("priority_encoder.vcd");
    $dumpvars(0,priority_encoder_tb);
    //normal
    d=8'b00000000;#5;
    d=8'b00000001;#5;
    d=8'b10000101;#5;
    d=8'b00001001;#5;
    //for all possibilities
    
   
    $finish;
end
endmodule

