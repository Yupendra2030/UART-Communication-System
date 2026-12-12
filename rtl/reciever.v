`timescale 1ns / 1ps


module reciever(
    input clk, rst, rx, rdy_clr, clk_enb,
    output reg rdy,
    output reg framing_error,
    output reg [11:0] data_out,
    output reg rx_overrun
);

    parameter IDLE  = 2'b00;
    parameter START = 2'b01;
    parameter DATA  = 2'b10;
    parameter STOP  = 2'b11;

    reg [1:0] state = IDLE;
    reg [3:0] sample = 0;
    reg [3:0] index = 0;
    reg [11:0] temp_register = 0;
    
    reg rx_meta,rx_sync;
    
    always @(posedge clk) begin
        if(rst) begin
            rx_meta <= 1'b1;
            rx_sync <= 1'b1;
        end
        else begin
            rx_meta <= rx;
            rx_sync <= rx_meta;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            state         <= IDLE;
            sample        <= 4'd0;
            index         <= 4'd0;
            temp_register <= 12'd0;
            data_out      <= 12'd0;
            rdy           <= 1'b0;
            framing_error <= 1'b0;
            rx_overrun <= 1'b0;
        end
        else begin
            if (rdy_clr) begin
                rdy <= 1'b0;
            end
            if (clk_enb) begin
                case (state)

                    IDLE: begin
                        sample <= 4'd0;
                        if (rx_sync == 1'b0) begin
                            state <= START;
                        end
                    end

                    START: begin
                        if (sample == 4'd7) begin
                            sample <= 4'd0;
                            if (rx_sync == 1'b0) begin
                                state <= DATA;
                                index <= 4'd0;
                                temp_register <= 12'd0;
                            end
                            else begin
                                state <= IDLE;
                            end
                        end
                        else begin
                            sample <= sample + 1'b1;
                        end
                    end

                    DATA: begin
                        if (sample == 4'd15) begin
                            sample <= 4'd0;
                            temp_register[index] <= rx_sync;

                            if (index == 4'd11)
                                state <= STOP;
                            else
                                index <= index + 1'b1;
                        end
                        else begin
                            sample <= sample + 1'b1;
                        end
                    end

                    STOP: begin
                        if (sample == 4'd15) begin
                            sample <= 4'd0;
                            state <= IDLE;

                            if (rx_sync == 1'b1) begin
                                if(rdy == 1'b1) begin
                                    rx_overrun <= 1'b1;
                                end
                                else begin
                                    data_out <= temp_register;
                                    rdy <= 1'b1;
                                 end
                            end
                            else begin
                                framing_error <= 1'b1;
                            end
                        end
                        else begin
                            sample <= sample + 1'b1;
                        end
                    end

                    default: begin
                        state <= IDLE;
                        sample <= 4'd0;
                        index <= 4'd0;
                    end

                endcase
            end
        end
    end

endmodule

