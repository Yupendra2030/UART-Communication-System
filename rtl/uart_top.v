module uart_top(
    input clk,
    input rst,
    input wr_en,
    input fifo_rd_en,
    input [7:0] data_in,
    output rdy,
    output data_check,
    output framing_error,
    output rx_overrun,
    output [7:0] data_out
);

    wire rx_clk_en;
    wire tx_clk_en;
    wire tx_temp;
    wire busy;
    wire [11:0] rx_frame;
    wire crc_ok;

    wire rx_rdy;
    wire [11:0] fifo_dout;
    wire fifo_full;
    wire fifo_empty;
    
    
    wire fifo_wr_en;
    wire receiver_clear;
    
    assign fifo_wr_en = rx_rdy && !fifo_full;
    assign receiver_clear = fifo_wr_en;
    
    fifo fifo1 (
    .clk(clk),
    .rst(rst),
    .wr_en(fifo_wr_en),
    .rd_en(fifo_rd_en),
    .din(rx_frame),
    .dout(fifo_dout),
    .full(fifo_full),
    .empty(fifo_empty)
   );
    
    baud_rate_gen bg1(
        .clk(clk),
        .rst(rst),
        .tx_enb(tx_clk_en),
        .rx_enb(rx_clk_en)
    );

    transmitter tx1 (
        .clk(clk),
        .wr_enb(wr_en),
        .rst(rst),
        .enb(tx_clk_en),
        .data_in(data_in),
        .tx(tx_temp),
        .busy(busy)
    );

    reciever rx1 (
        .clk(clk),
        .rst(rst),
        .rx(tx_temp),
        .rdy_clr(receiver_clear),
        .clk_enb(rx_clk_en),
        .rdy(rx_rdy),
        .framing_error(framing_error),
        .data_out(rx_frame),
        .rx_overrun(rx_overrun)
    );

    CRC_checker ch1(fifo_dout,crc_ok);
    assign rdy = !fifo_empty;
    assign data_out = fifo_dout[11:4];
    assign data_check = !fifo_empty && crc_ok;
endmodule
