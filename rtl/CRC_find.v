
module CRC_find(
    input  [7:0] data,
    output reg [3:0] crc_value
);
    parameter [4:0] divisor = 5'b11001;
    reg [11:0] temp_data;
    integer i;

    always @(*) begin
        temp_data = {data, 4'b0000};
        for (i = 11; i >= 4; i = i - 1) begin
            if (temp_data[i] == 1'b1) begin
                temp_data[i -: 5] =
                    temp_data[i -: 5] ^ divisor;
            end
        end
        crc_value = temp_data[3:0];
    end
endmodule

