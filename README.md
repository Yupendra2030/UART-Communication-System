# UART Transmitter–Receiver with CRC-4 and FIFO Buffering

### RTL Design and Simulation using Verilog HDL | Basys 3 Target Platform

## Project Overview

This project implements a UART (Universal Asynchronous Receiver/Transmitter) communication system using Verilog HDL.

The design includes a UART transmitter, UART receiver, CRC-4 generation and checking, asynchronous input synchronization, and FIFO buffering.

The system is evaluated using a Verilog testbench and UART loopback simulation.

**Project status:** RTL implementation and simulation; further verification and FPGA hardware validation pending.

## System Architecture

The system consists of the following modules:

1. Baud Rate Generator
2. UART Transmitter
3. UART Receiver
4. CRC-4 Generator
5. CRC Checker
6. 12-bit FIFO (Depth 16)
7. Top-Level UART Module

## Key Specifications

| Parameter | Value |
|---|---|
| HDL | Verilog |
| Target FPGA | Artix-7 (Basys 3) |
| Clock frequency | 100 MHz |
| Baud rate | 9600 |
| Data width | 8 bits |
| CRC width | 4 bits |
| FIFO width | 12 bits |
| FIFO depth | 16 |
| Receiver sampling | 16× oversampling |
| Verification | RTL simulation |

## Repository Structure

```text
UART-Communication-System/
│
├── rtl/
│   ├── baud_rate_gen.v
│   ├── transmitter.v
│   ├── reciever.v
│   ├── fifo.v
│   ├── CRC_find.v
│   ├── CRC_checker.v
│   └── uart_top.v
│
├── sim/
│   └── uart_top_tb.v
│
├── docs/
│   ├── UART_Project_Report.pdf
│   └── architecture.png
│
├── results/
│   └── simulation_waveform.png
│
├── README.md
└── .gitignore
```

## Simulation and Verification

Four UART loopback test cases were evaluated:

| Test | Input | Received Data |
|---|---|---|
| 1 | 0x41 | 0x41 |
| 2 | 0x55 | 0x55 |
| 3 | 0x00 | 0x00 |
| 4 | 0xE1 | 0xE1 |

The received data matched the expected values in the reported simulation.

**Current verification limitations:**

- CRC checker status requires further debugging and verification.
- FIFO boundary and simultaneous read/write conditions need additional testing.
- Framing error and overflow handling require more comprehensive test cases.
- FPGA hardware implementation and validation are pending.

## Tools Used

- AMD Vivado
- Verilog HDL
- VS Code
- Git and GitHub

## Future Improvements

- Debug and validate CRC-4 checking.
- Develop additional directed and randomized test cases.
- Verify FIFO overflow, underflow and simultaneous operations.
- Add FPGA pin constraints for Basys 3.
- Implement the design on physical FPGA hardware.
- Improve verification coverage.

## Learning Outcomes

Through this project, I explored:

- RTL design using Verilog HDL.
- UART serial communication.
- Baud-rate generation and oversampling.
- CRC-based error detection.
- FIFO architecture and buffering.
- Testbench development and waveform analysis.
- Modular hardware design.

## Author

**Yupendra Kumar**

B.Tech Electrical Engineering  
Integrated Circuit Design and Technology  
Indian Institute of Technology Ropar

GitHub: https://github.com/Yupendra2030

---

*This project is an ongoing learning and engineering development effort in digital design and semiconductor technology.*