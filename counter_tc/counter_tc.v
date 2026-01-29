module mod10_counter_with_tc (
    input  wire clk,
    input  wire reset,
    input  wire en,
    output reg  [3:0] count,
    output wire tc       
);

assign tc = (count == 4'd9);

always @(posedge clk) begin
    if (reset)
        count <= 4'd0;
    else if (en) begin
        if (count == 4'd9)
            count <= 0;
        else
            count <= count + 1;
    end
end

endmodule
