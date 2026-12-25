# 01. 1-Bit Full Adder Using Verilog HDL

## Overview

This experiment implements a 1-bit Full Adder using Verilog Hardware Description Language (HDL). A Full Adder is a combinational logic circuit that performs binary addition of three 1-bit inputs and generates Sum and Carry-out outputs.

## Aim

To design and verify a 1-bit Full Adder using Verilog HDL and understand its combinational logic functionality.

## Functional Description

The Full Adder takes three inputs:

- **A** – First binary input
- **B** – Second binary input
- **Cin** – Carry input from the previous stage

It produces two outputs:

- **Sum** – Result of binary addition
- **Cout** – Carry output to the next stage

## Logic Equations

**Sum Equation**

```text
Sum = A ^ B ^ Cin
```

**Carry Equation**

```text
Cout = (A & B) | (B & Cin) | (A & Cin)
```

## Truth Table

| A | B | Cin | Sum | Cout |
|---|---|-----|-----|------|
| 0 | 0 | 0   | 0   | 0    |
| 0 | 0 | 1   | 1   | 0    |
| 0 | 1 | 0   | 1   | 0    |
| 0 | 1 | 1   | 0   | 1    |
| 1 | 0 | 0   | 1   | 0    |
| 1 | 0 | 1   | 0   | 1    |
| 1 | 1 | 0   | 0   | 1    |
| 1 | 1 | 1   | 1   | 1    |

## Verilog Implementation

The design is implemented using continuous assignments and basic Boolean operators such as XOR, AND, and OR.

## Repository Structure

```text
01-full-adder/
├── .gitkeep
├── full_adder.v
├── tb_full_adder.v
├── README.md
└── simulation/
    └── (Add actual simulation screenshots here)
```

## Tools and Technologies

- Verilog HDL
- Cadence Virtuoso
- Cadence simulation environment

## Verification

A Verilog testbench is included to apply all eight possible input combinations and verify the Sum and Carry-out outputs.

Simulation waveforms and results will be added after running and checking the testbench in the Cadence environment.

## Learning Outcomes

- Understanding combinational logic circuits.
- Designing a Full Adder using Verilog HDL.
- Implementing Boolean expressions in RTL.
- Writing Verilog testbenches.
- Understanding digital circuit simulation and functional verification.

## Conclusion

The 1-bit Full Adder design demonstrates the implementation of binary addition using Verilog HDL. This experiment provides practical understanding of combinational circuit design and RTL-based digital logic development.
