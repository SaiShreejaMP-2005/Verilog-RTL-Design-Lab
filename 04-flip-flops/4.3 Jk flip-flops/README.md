# 4.3 JK Flip-Flop Using Verilog HDL

## Overview

This experiment focuses on the design and implementation of a JK Flip-Flop using Verilog Hardware Description Language (HDL).

A JK Flip-Flop is a sequential logic circuit used to store one bit of binary information. It is an improved version of the SR Flip-Flop and eliminates the invalid input condition by providing a toggle operation when both inputs are active.

## Aim

To design and verify a JK Flip-Flop using Verilog HDL and understand its Set, Reset, Hold, and Toggle operations.

## Functional Description

The JK Flip-Flop consists of the following signals:

### Inputs

- **J:** Set control input.
- **K:** Reset control input.
- **CLK:** Clock signal.

### Outputs

- **Q:** Stored output.
- **Q̅:** Complementary output, if provided by the design.

## Working Principle

The JK Flip-Flop operates based on the J and K input combinations at the active clock edge.

1. When J = 0 and K = 0, the previous output is retained.
2. When J = 0 and K = 1, the output is reset to 0.
3. When J = 1 and K = 0, the output is set to 1.
4. When J = 1 and K = 1, the output toggles to its complementary state.

## Truth Table

| J | K | Next State (Q) | Operation |
| - | - | -------------- | --------- |
| 0 | 0 | Previous Q     | Hold      |
| 0 | 1 | 0              | Reset     |
| 1 | 0 | 1              | Set       |
| 1 | 1 | Q̅             | Toggle    |

## Verilog Implementation

The JK Flip-Flop is implemented using Verilog HDL with sequential logic and clock-sensitive operations.

The J and K inputs control the next state of the output according to the JK Flip-Flop truth table.

## Repository Structure

```text
jk-flip-flop/
├── jk_flipflop.v
├── README.md
└── simulation/
    ├── jk_flipflop_schematic.png
    └── jk_flipflop_waveform.png
```

## Tools and Technologies

- Verilog HDL
- Cadence Virtuoso
- Cadence simulation environment

## Verification

A testbench can be used to apply all four J and K input combinations and verify the corresponding output behaviour.

The schematic and waveform screenshots are maintained in the simulation folder as design evidence.

## Applications

- Digital counters
- Frequency dividers
- Control circuits
- Registers
- Sequential logic systems

## Learning Outcomes

- Understanding JK Flip-Flop operation.
- Learning Set, Reset, Hold, and Toggle conditions.
- Understanding clock-triggered sequential logic.
- Implementing a JK Flip-Flop using Verilog HDL.
- Verifying sequential circuit behaviour through simulation.

## Conclusion

The JK Flip-Flop experiment demonstrates the implementation of a one-bit sequential storage element using Verilog HDL. It provides practical understanding of state transitions, toggle operations, and clock-controlled digital circuits.
