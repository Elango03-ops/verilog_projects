module up_counter #(parameter [7:0] count_max=8'd10)(
    input clk,
    
    input rst_n,
    input en,
    output reg [7:0] count,
    output reg [3:0] trigger
);
   
    always @(posedge clk) begin
        
          if (!rst_n) begin
           count <= 8'b0;
           trigger <= 4'b0;
          end
          else if (en) begin
            
            if(count==count_max)begin
                count <=8'b0;
                trigger <= trigger+1;
                end
            else begin
                count <= count + 1;
            end
          end

          
           

        
        end
        

endmodule
   
        

    
