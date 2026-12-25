# 03. 32-Bit Arithmetic Logic Unit (ALU) Using Verilog HDL

## Overview

This experiment focuses on the design and implementation of a 32-bit Arithmetic Logic Unit (ALU) using Verilog Hardware Description Language (HDL).

An ALU is a fundamental component of a processor that performs arithmetic and logical operations on binary data based on control signals.

## Aim

To design and implement a 32-bit ALU using Verilog HDL and understand the execution of different arithmetic and logical operations.

## Functional Description

The 32-bit ALU accepts two 32-bit input operands and a control signal to select the required operation.

### Inputs
- **A:** First 32-bit input operand.
- **B:** Second 32-bit input operand.
- **ALU Control:** Selects the operation to be performed.
- **Clock:** Timing input, if used in the design.

### Output
- **Result:** 32-bit output containing the result of the selected operation.

## Operations

The ALU may support the following operations, depending on the implemented RTL:

- Addition
- Subtraction
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- Bitwise NAND
- Bitwise NOR
- Bitwise NOT

## Verilog Implementation

The ALU is implemented using Verilog HDL. The operation is selected using control signals, and the corresponding arithmetic or logical result is generated.

## Repository Structure

```text
03-alu-32bit/
├── alu.v
├── tb_alu.v
├── README.md
└── simulation/
    ├── alu_waveform_original.png
    └── alu_layout_capture.png
```

## Tools and Technologies

- Verilog HDL
- Cadence Virtuoso
- Cadence simulation environment

## Verification

A Verilog testbench is included to apply different input combinations and verify the ALU operations.

Simulation waveforms and design evidence are maintained in the simulation folder.

## Applications

- Microprocessors
- Microcontrollers
- Central Processing Units (CPU)
- Digital Signal Processors
- Embedded computing systems

## Learning Outcomes

- Understanding the architecture and functionality of an ALU.
- Designing arithmetic and logical operations using Verilog.
- Working with 32-bit data operands.
- Understanding operation selection using control signals.
- Developing Verilog testbenches.
- Observing digital circuit behaviour through simulation.

## Conclusion

The 32-bit ALU experiment provides practical experience in RTL design and implementation of arithmetic and logical operations. It helps develop an understanding of the role of an ALU in processor architecture and digital systems.
