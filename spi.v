`timescale 1ns / 1ps

module spi #(parameter CLK_DIV=4)
(
input clk,
input rst,
input [7:0] tx_data,
input start,
input miso,
output reg [7:0] rx_data,
output reg busy,
output reg done,
output reg sclk,
output reg mosi,
output reg cs
);

reg [7:0] tx_shift;
reg [7:0] rx_shift;
reg [2:0] bitcounter;
reg [15:0] clockcounter;

always @(posedge clk or posedge rst) begin

    if(rst) begin
        tx_shift <= 8'd0;
        rx_shift <= 8'd0;
        bitcounter <= 3'd0;
        clockcounter <= 16'd0;
        rx_data <= 8'd0;
        mosi <= 1'b0;
        sclk <= 1'b0;
        busy <= 1'b0;
        done <= 1'b0;
        cs <= 1'b1;
    end

    else if(start && !busy) begin
        busy <= 1'b1;
        done <= 1'b0;
        cs <= 1'b0;

        tx_shift <= tx_data;
        rx_shift <= 8'd0;
        bitcounter <= 3'd0;
        clockcounter <= 16'd0;

        sclk <= 1'b0;
        mosi <= tx_data[7];
    end

    else if(busy) begin

        if(clockcounter == CLK_DIV-1) begin

            clockcounter <= 16'd0;

            if(sclk == 1'b0) begin
                // Rising edge
                sclk <= 1'b1;
                rx_shift <= {rx_shift[6:0],miso};
            end

            else begin
                // Falling edge
                sclk <= 1'b0;

                if(bitcounter == 3'd7) begin
                    busy <= 1'b0;
                    done <= 1'b1;
                    cs <= 1'b1;
                    mosi <= 1'b0;

                    rx_data <= {rx_shift[6:0],miso};
                end

                else begin
                    tx_shift <= {tx_shift[6:0],1'b0};
                    mosi <= tx_shift[6];
                    bitcounter <= bitcounter + 1'b1;
                end
            end
        end

        else begin
            clockcounter <= clockcounter + 1'b1;
        end
    end

end

endmodule