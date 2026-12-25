# 04. Flip-Flops Using Verilog HDL

## Overview

This experiment covers the design and implementation of three fundamental sequential logic circuits using Verilog Hardware Description Language (HDL):

1. D Flip-Flop
2. SR Flip-Flop
3. JK Flip-Flop

Flip-Flops are digital sequential circuits that store one bit of binary information. They are widely used in registers, counters, memory elements, and digital systems.

## Aim

To design and study D, SR, and JK Flip-Flops using Verilog HDL and understand their operation, truth tables, and state transitions.

## 1. D Flip-Flop

A D Flip-Flop (Data Flip-Flop) stores one bit of data. It captures the input value at the active clock edge and transfers it to the output.

**Operation:**
- D = 0 → Q = 0
- D = 1 → Q = 1

**Characteristic Table**

| D | Next State (Q) |
|---|---|
| 0 | 0 |
| 1 | 1 |

**Files:**
- `d_flipflop.v` – Verilog design module.
- `tb_flipflop.v` – Testbench for functional verification.

## 2. SR Flip-Flop

An SR (Set-Reset) Flip-Flop is a sequential circuit with two control inputs: Set and Reset.

**Operation:**
- S = 0, R = 0 → Hold
- S = 0, R = 1 → Reset
- S = 1, R = 0 → Set
- S = 1, R = 1 → Invalid for the conventional active-high SR implementation.

**Truth Table**

| S | R | Next State (Q) | Operation |
|---|---|---|---|
| 0 | 0 | Previous Q | Hold |
| 0 | 1 | 0 | Reset |
| 1 | 0 | 1 | Set |
| 1 | 1 | Invalid | Forbidden |

**Files:**
- `sr_flipflop.v` – Verilog design module.
- `tb_flipflop.v` – Testbench for functional verification.

## 3. JK Flip-Flop

A JK Flip-Flop is an improved version of the SR Flip-Flop. It eliminates the invalid input condition by providing a toggle operation when both inputs are HIGH.

**Operation:**
- J = 0, K = 0 → Hold
- J = 0, K = 1 → Reset
- J = 1, K = 0 → Set
- J = 1, K = 1 → Toggle

**Truth Table**

| J | K | Next State (Q) | Operation |
|---|---|---|---|
| 0 | 0 | Previous Q | Hold |
| 0 | 1 | 0 | Reset |
| 1 | 0 | 1 | Set |
| 1 | 1 | Q̅ | Toggle |

**Files:**
- `jk_flipflop.v` – Verilog design module.
- `tb_flipflop.v` – Testbench for functional verification.

## Repository Structure

```text
04-flip-flops/
│
├── README.md
│
├── d-flip-flop/
│   ├── d_flipflop.v
│   ├── tb_flipflop.v
│   ├── README.md
│   └── simulation/
│       ├── schematic
│       └── waveform
│
├── sr-flip-flop/
│   ├── sr_flipflop.v
│   ├── tb_flipflop.v
│   ├── README.md
│   └── simulation/
│       ├── schematic
│       └── waveform
│
└── jk-flip-flop/
    ├── jk_flipflop.v
    ├── tb_flipflop.v
    ├── README.md
    └── simulation/
        ├── schematic
        └── waveform
```

## Tools and Technologies

- Verilog HDL
- Cadence Virtuoso
- Cadence simulation environment

## Verification

Each flip-flop design includes a corresponding Verilog testbench to apply input combinations and verify the expected sequential behaviour.

The available simulation evidence includes schematic and waveform screenshots for the individual designs.

## Applications

- Digital registers
- Memory storage elements
- Digital counters
- Frequency dividers
- Control circuits
- Processor and digital system design

## Learning Outcomes

- Understanding sequential logic circuits.
- Learning the operation of D, SR, and JK Flip-Flops.
- Understanding clock-triggered data storage.
- Studying Set, Reset, Hold, and Toggle operations.
- Implementing sequential circuits using Verilog HDL.
- Writing testbenches for functional verification.
- Understanding simulation-based verification.

## Conclusion

The three flip-flop experiments provide practical knowledge of sequential logic design using Verilog HDL. They demonstrate different methods of storing and controlling binary data and build a foundation for designing registers, counters, and other digital systems.
