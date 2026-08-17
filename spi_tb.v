`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.08.2026 21:55:34
// Design Name: 
// Module Name: spi_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module spi_tb;

reg clk;
reg rst;
reg [7:0] tx_data;
reg start;
reg miso;

wire [7:0] rx_data;
wire busy;
wire done;
wire sclk;
wire mosi;
wire cs;

spi #(4) uut (
    .clk(clk),
    .rst(rst),
    .tx_data(tx_data),
    .start(start),
    .miso(miso),
    .rx_data(rx_data),
    .busy(busy),
    .done(done),
    .sclk(sclk),
    .mosi(mosi),
    .cs(cs)
);

// 10 ns clock
always #5 clk = ~clk;

reg [7:0] slave_data;
integer i;

initial begin

    clk = 0;
    rst = 1;
    tx_data = 8'b1010_1100;
    start = 0;
    miso = 0;

    #20;
    rst = 0;

    // Start SPI transfer
    #10;
    start = 1;
    #10;
    start = 0;

    // Slave sends 01010011
    slave_data = 8'b0101_0011;

    // Wait for CS to go low
    wait(cs == 0);

    // Send MISO bits on falling edge of SCLK
    for(i = 7; i >= 0; i = i - 1) begin
        @(negedge sclk);
        miso = slave_data[i];
    end

    wait(done == 1);

    #20;

    $display("TX DATA = %b", tx_data);
    $display("RX DATA = %b", rx_data);

    if(rx_data == 8'b0101_0011)
        $display("SPI TEST PASSED");
    else
        $display("SPI TEST FAILED");

    $finish;

end

endmodule