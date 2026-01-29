module priority_encoder(
    input [7:0] d,
    output reg [2:0] y,
    output reg v);
    always @(*) begin
        casez(d)
          8'b1???????: begin
            y=3'd7;
            v=1'b1;
          end
          8'b01??????:begin 
            y=3'd6;
            v=1'b1; 
          end
           8'b001?????:begin 
            y=3'd5;
            v=1'b1;
           end
            8'b0001????:begin 
            y=3'd4;
            v=1'b1; end
            8'b00001???:begin 
            y=3'd3;
            v=1'b1;
            end
            8'b000001??:begin 
            y=3'd2;
            v=1'b1; end
            8'b0000001?:begin 
            y=3'd1;
            v=1'b1; 
            end
            8'b00000001:begin 
            y=3'd0;
            v=1'b1;end
            default: begin
                y=3'b000;
                v=1'b0;
            end
        endcase
    end

             
           

        
endmodule
