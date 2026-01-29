module up_counter (
    input  wire clk,
    input  wire reset,   
    input  wire en,      
    output reg  [3:0] count
);

always @(posedge clk) begin
    if (reset)
        count <= 0;          
    else if (en)
        count <= count + 1;     
    else
        count <= count;          
end

endmodule
