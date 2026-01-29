module pulse_strecher (input clk,input rst_n,input pulse_in,output reg pulse_out);
parameter N = 4 ;
reg [$clog2(N+1)-1:0] count; 

always @(posedge clk) begin
    if(!rst_n) begin
        count<=0;
        pulse_out<=0;
    end
    else begin
        if(count==0 && pulse_in)begin
            count<=N;
            pulse_out<=1;
        end
        else if (count>0) begin
            count<=count-1;
            if(count==1) begin
                pulse_out<=0;
            end
        end
    end
end
endmodule
