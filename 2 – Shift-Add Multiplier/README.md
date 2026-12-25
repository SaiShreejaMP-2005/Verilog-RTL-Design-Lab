# 02. Shift-Add Multiplier Using Verilog HDL

## Overview

This experiment implements a Shift-Add Multiplier using Verilog Hardware Description Language (HDL). The Shift-Add multiplication technique performs binary multiplication through successive shifting and addition operations.

It is a sequential arithmetic implementation commonly used in digital systems and processor datapaths.

## Aim

To design and implement a Shift-Add Multiplier using Verilog HDL and understand the operation of binary multiplication using shift and addition techniques.

## Functional Description

The Shift-Add Multiplier performs multiplication by repeatedly adding shifted versions of the multiplicand according to the bits of the multiplier.

The main operations include:

- **Initialization:** Load the multiplicand and multiplier.
- **Shift:** Shift the multiplicand and multiplier as required.
- **Add:** Add the shifted multiplicand to the partial product when the corresponding multiplier bit is 1.
- **Iteration:** Repeat the process until all multiplier bits are processed.
- **Result:** Obtain the final binary multiplication result.

## Working Principle

The multiplication process is based on the following binary arithmetic principles:

1. Examine the least significant bit of the multiplier.
2. If the bit is 1, add the multiplicand to the partial product.
3. Shift the multiplicand left.
4. Shift the multiplier right.
5. Repeat the process for the required number of bits.

## Verilog Implementation

The design is implemented using Verilog HDL with registers, shift operations, addition logic, and sequential control.

## Repository Structure

```text
02-shift-add-multiplier/
├── shift_add_multiplier.v
├── tb_multiplier.v
├── README.md
└── simulation/
    ├── shift_add_multiplier_original_waveform.png
    └── shift_add_multiplier_original_schematic.gif
```

## Tools and Technologies

- Verilog HDL
- Cadence Virtuoso
- Cadence simulation environment

## Verification

A Verilog testbench is included to apply input values and verify the multiplication operation.

The simulation waveform and schematic evidence can be included in the simulation folder to demonstrate the design and its behaviour.

## Applications

- Arithmetic Logic Units (ALUs)
- Digital Signal Processing (DSP)
- Microprocessors and microcontrollers
- Digital arithmetic circuits
- Hardware multiplication units

## Learning Outcomes

- Understanding binary multiplication.
- Learning the shift-and-add multiplication algorithm.
- Implementing sequential arithmetic operations using Verilog.
- Understanding registers and shift operations.
- Writing testbenches for functional verification.
- Observing digital circuit behaviour through simulation.

## Conclusion

The Shift-Add Multiplier experiment demonstrates the implementation of binary multiplication using sequential shift and addition operations in Verilog HDL. It provides practical knowledge of arithmetic circuit design and RTL implementation.
