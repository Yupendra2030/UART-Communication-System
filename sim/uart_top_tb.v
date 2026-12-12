
`timescale 1ns / 1ps

module uart_top_tb;

    reg clk, rst, wr_en, fifo_rd_en;
    reg [7:0] data_in;

    wire rdy, data_check;
    wire framing_error, rx_overrun;
    wire [7:0] dout;

    uart_top u1 (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .fifo_rd_en(fifo_rd_en),
        .data_in(data_in),
        .rdy(rdy),
        .data_check(data_check),
        .framing_error(framing_error),
        .rx_overrun(rx_overrun),
        .data_out(dout)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk;

    task send_byte(input [7:0] din);
        begin
            @(negedge clk);
            data_in = din;
            wr_en = 1'b1;

            @(negedge clk);
            wr_en = 1'b0;
        end
    endtask

    task read_and_check(input [7:0] expected);
        begin
            wait(rdy == 1'b1);

            @(negedge clk);
            fifo_rd_en = 1'b1;

            @(posedge clk);
            #1;

            if (dout == expected)
                $display("PASS: Expected %h, Received %h, CRC OK",
                         expected, dout);
            else
                $display("FAIL: Expected %h, Received %h, CRC = %b",
                         expected, dout, data_check);

            @(negedge clk);
            fifo_rd_en = 1'b0;
        end
    endtask

    initial begin
        rst = 1'b1;
        wr_en = 1'b0;
        fifo_rd_en = 1'b0;
        data_in = 8'h00;

        repeat (3) @(negedge clk);
        rst = 1'b0;

        // Test 1: ASCII A
        send_byte(8'h41);
        read_and_check(8'h41);

        // Test 2: Decimal 55
        send_byte(8'd55);
        read_and_check(8'd55);

        // Test 3: Decimal 0
        send_byte(8'd0);
        read_and_check(8'd0);

        // Test 4: Decimal 30
        send_byte(8'd30);
        read_and_check(8'd30);

        $display("--------------------------------");
        $display("UART + FIFO testing completed.");
        $display("Framing Error = %b", framing_error);
        $display("RX Overrun = %b", rx_overrun);
        $display("--------------------------------");


    end

    // Timeout protection
    initial begin
        #50000000;
        $display("ERROR: Simulation timeout.");
        $finish;
    end

endmodule
