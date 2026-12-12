
module fifo(input clk,rst,wr_en,rd_en,input [11:0] din,output reg [11:0] dout,output full,empty);
    parameter DEPTH = 16;
    reg [11:0] memory [0:DEPTH - 1];
    reg [3:0] wr_ptr;
    reg [3:0] rd_ptr;
    reg [4:0] count;
    
    assign empty = (count == 5'd0);
    assign full = (count == DEPTH);
    

    
    always @(posedge clk) begin
        if(rst) begin
            wr_ptr <= 4'd0;
        end
        else begin
            if(wr_en && !full) begin
                memory[wr_ptr] <= din;
                wr_ptr <= wr_ptr + 1'b1;
             end
         end
        end
        
        always @(posedge clk) begin
                if (rst) begin
                     rd_ptr <= 4'd0;
                     dout   <= 12'd0;
                end
                else begin
                    if (rd_en && !empty) begin
                        dout   <= memory[rd_ptr];
                        rd_ptr <= rd_ptr + 1'b1;
                    end
                end
        end
        
        always @(posedge clk) begin
            if (rst) begin
                count <= 5'd0;
            end
            else begin
                case ({wr_en && !full, rd_en && !empty})
                    2'b10: count <= count + 1'b1;
                    2'b01: count <= count - 1'b1;
                    default: count <= count;
                endcase
            end
        end
endmodule
