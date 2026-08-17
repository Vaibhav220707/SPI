# SPI Communication Protocol using Verilog HDL

## Overview

This project implements a Serial Peripheral Interface (SPI) communication system using Verilog HDL. SPI is a synchronous, full-duplex communication protocol commonly used for communication between microcontrollers, sensors, memory devices, and other peripherals.

The design demonstrates serial data transmission and reception using SPI signals and shift-register-based data handling. A Verilog testbench is included to verify the functionality of the SPI design through simulation.

## Features

- SPI Master implementation
- Serial data transmission through MOSI
- Serial data reception through MISO
- SPI clock generation
- Chip Select (CS) control
- Shift-register-based data transfer
- Verilog HDL implementation
- Simulation testbench for functional verification

## SPI Signals

| Signal | Description |
|--------|-------------|
| MOSI | Master Out Slave In |
| MISO | Master In Slave Out |
| SCLK | SPI Clock |
| CS | Chip Select |

## Project Structure

```text
SPI-Verilog/
├── spi.v
├── spi_tb.v
└── README.md

```

## Author
**Vaibhav D. Zantye**
