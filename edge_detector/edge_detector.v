module edge_detector(
    input signal_in,
    input clk,
    input rst_n,
    output reg edge_out
);
reg sig_pre;

always @(posedge clk
) begin
    if(!rst_n) begin
        sig_pre <= 0;
        edge_out <= 0;
    end
    else begin
        
        edge_out <= signal_in & ~sig_pre;
        sig_pre <= signal_in;
    end
end
endmodule