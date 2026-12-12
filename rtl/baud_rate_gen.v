`timescale 1ns / 1ps

module baud_rate_gen(input clk,rst,output reg tx_enb,rx_enb);
    
    parameter integer clk_frequency = 100_000_000;
    parameter integer baud_rate   = 9600;
    localparam integer tx_cycle_per_bit = clk_frequency / baud_rate;
    localparam integer rx_cycle_per_bit = tx_cycle_per_bit / 16;
    reg [13:0] tx_counter;
    reg [9:0] rx_counter;
    always @(posedge clk)begin
        if (rst) begin
            tx_counter <= 0;
            rx_counter <= 0;
            tx_enb <= 0;
            rx_enb <= 0;
        end
        else begin
        if(tx_counter == tx_cycle_per_bit - 1) begin
            tx_counter <= 14'd0;
            tx_enb <= 1'b1;
            end
        else begin
            tx_counter <= tx_counter + 1'b1;
            tx_enb <= 1'b0;
            end
            
        if(rx_counter == rx_cycle_per_bit - 1) begin
            rx_counter <= 10'd0;
            rx_enb <= 1'b1;
            end
        else begin
            rx_counter <= rx_counter + 1'b1;
            rx_enb <= 1'b0;
            end
        end
     end
endmodule
