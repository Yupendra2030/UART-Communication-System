module transmitter(
    input clk,
    input wr_enb,
    input rst,
    input enb,
    input [7:0] data_in,
    output reg tx,
    output busy,
    output reg tx_done
);

    parameter idle_state  = 2'b00;
    parameter start_state = 2'b01;
    parameter data_state  = 2'b10;
    parameter stop_state  = 2'b11;
    
   
    reg [11:0] data;
    reg [3:0] index;
    reg [1:0] state = idle_state;
    wire [3:0] crc_value;
    
    CRC_find crc1(data_in,crc_value);

    assign busy = (state != idle_state);

    always @(posedge clk) begin
        if (rst) begin
            state <= idle_state;
            tx    <= 1'b1;
            index <= 4'b0;
            data  <= 12'b0;
            tx_done <= 1'b0;
        end
        else begin
            tx_done <= 1'b0;
            case (state)

                idle_state: begin
                    tx <= 1'b1;

                    if (wr_enb) begin
                        data  <= {data_in,crc_value};
                        index <= 4'b0;
                        state <= start_state;
                    end
                    else begin
                        state <= idle_state;
                    end
                end

                start_state: begin
                    if (enb) begin
                        tx    <= 1'b0;
                        state <= data_state;
                    end
                end

                data_state: begin
                    if (enb) begin
                        tx <= data[index];

                        if (index == 4'd11) begin
                            state <= stop_state;
                        end
                        else begin
                            index <= index + 1'b1;
                        end
                    end
                end

                stop_state: begin
                    if (enb) begin
                        tx    <= 1'b1;
                        state <= idle_state;
                        tx_done <= 1'b1;
                    end
                end

                default: begin
                    state <= idle_state;
                    tx    <= 1'b1;
                    index <= 4'b0;
                end

            endcase
        end
    end

endmodule

