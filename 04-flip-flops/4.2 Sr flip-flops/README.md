# 04.2 SR Flip-Flop Using Verilog HDL

## Overview

This experiment focuses on the design and implementation of an SR (Set-Reset) Flip-Flop using Verilog Hardware Description Language (HDL).

An SR Flip-Flop is a sequential logic circuit used to store one bit of binary information. It has two control inputs, Set (S) and Reset (R), which determine the state of the output.

## Aim

To design and verify an SR Flip-Flop using Verilog HDL and understand its set, reset, hold, and invalid conditions.

## Functional Description

The SR Flip-Flop consists of the following signals:

### Inputs
- **S (Set):** Sets the output Q to logic 1.
- **R (Reset):** Resets the output Q to logic 0.
- **CLK:** Clock signal, if used in the implementation.

### Outputs
- **Q:** Stored output.
- **Q̅:** Complementary output, if provided.

## Working Principle

The SR Flip-Flop operates according to the Set and Reset input conditions.

1. When Set is active, the output becomes 1.
2. When Reset is active, the output becomes 0.
3. When both inputs are inactive, the previous output is retained.
4. When both inputs are active, the condition is invalid for the conventional active-high SR implementation.

## Truth Table

For a conventional active-high SR Flip-Flop:

| S | R | Next State (Q) | Operation |
|---|---|---|---|
| 0 | 0 | Previous Q | Hold |
| 0 | 1 | 0 | Reset |
| 1 | 0 | 1 | Set |
| 1 | 1 | Invalid | Forbidden |

## Verilog Implementation

The SR Flip-Flop is implemented using Verilog HDL to represent the set, reset, and hold operations.

The exact clocking and input behaviour depend on the RTL implementation.

## Repository Structure

```text
sr-flip-flop/
├── sr_flipflop.v
├── README.md
└── simulation/
    ├── sr_flipflop_schematic.png
    └── sr_flipflop_waveform.png
```

## Tools and Technologies

- Verilog HDL
- Cadence Virtuoso
- Cadence simulation environment

## Verification

The design can be verified by applying different Set and Reset input combinations and observing the output response.

The schematic and waveform screenshots are maintained in the simulation folder as design evidence.

## Applications

- Data storage circuits
- Control circuits
- Digital registers
- Memory elements
- Sequential logic systems

## Learning Outcomes

- Understanding SR Flip-Flop operation.
- Learning Set, Reset, and Hold conditions.
- Understanding sequential logic design.
- Implementing an SR Flip-Flop using Verilog HDL.
- Verifying circuit behaviour through simulation.

## Conclusion

The SR Flip-Flop experiment demonstrates the implementation of a one-bit storage circuit using Set and Reset control inputs. It provides practical knowledge of sequential logic and data storage in digital systems.
