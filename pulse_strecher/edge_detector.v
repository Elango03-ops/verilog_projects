module edge_detector (input clk,input rst_n, input signal_in,output reg edge_out);
reg signal_prev;
always @(posedge clk) begin
    if(!rst_n) begin
        signal_prev<=0;
        edge_out<=0;
    end
    else begin
        edge_out<= signal_in & ~signal_prev;
        signal_prev<=signal_in;
    end
end
endmodule
