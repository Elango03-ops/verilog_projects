module top(
    input signal_in,
    input rst_n,
    input clk,
    output pulse_out);
    wire edge_pulse;

    edge_detector edge1 (
        .clk(clk),
        .rst_n(rst_n),
        .signal_in(signal_in),
        .edge_out(edge_pulse)
    );

    pulse_strecher pulse1(
        .clk(clk),
        .rst_n(rst_n),
        .pulse_out(pulse_out),
        .pulse_in(edge_pulse)
    );
endmodule
