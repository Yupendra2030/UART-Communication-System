
module CRC_checker(input [11:0] data,output reg correct_data);
    parameter [4:0] divisor = 5'b11001;
    reg [11:0] temp_data;
    reg [3:0] crc_value;
    integer i;

    always @(*) begin
        temp_data = data;
        for (i = 11; i >= 4; i = i - 1) begin
            if (temp_data[i] == 1'b1) begin
                temp_data[i -: 5] =
                    temp_data[i -: 5] ^ divisor;
            end
        end
        crc_value = temp_data[3:0];
        if(crc_value == 4'd0)
            correct_data = 1'b1;
        else
            correct_data = 1'b0;
    end
endmodule
