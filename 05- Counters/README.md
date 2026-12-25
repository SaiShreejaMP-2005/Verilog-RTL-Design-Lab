# 05. Counters Using Verilog HDL

## Overview

This experiment focuses on the design and implementation of digital counters using Verilog Hardware Description Language (HDL).

A counter is a sequential logic circuit that counts clock pulses and changes its output state according to a predefined sequence. Counters are widely used in digital systems, timing circuits, frequency dividers, and control applications.

This experiment includes:

1. Binary Counter
2. Mod-N Counter

## Aim

To design and implement binary and Mod-N counters using Verilog HDL and understand their counting sequences and sequential operation.

## 1. Binary Counter

### Overview

A Binary Counter is a sequential circuit that counts clock pulses in binary format. Its output changes with each active clock edge.

### Working Principle

1. The counter receives a clock signal.
2. At every active clock edge, the count value increments.
3. The counter follows a binary counting sequence.
4. After reaching its maximum count, it rolls over to zero for an N-bit counter.

### Example: 3-Bit Binary Counting Sequence

| Clock Pulse | Binary Output |
|---|---|
| 0 | 000 |
| 1 | 001 |
| 2 | 010 |
| 3 | 011 |
| 4 | 100 |
| 5 | 101 |
| 6 | 110 |
| 7 | 111 |
| 8 | 000 |

### Verilog File

- `counter.v` – Verilog implementation of the binary counter.

## 2. Mod-N Counter

### Overview

A Mod-N Counter is a sequential circuit that counts from 0 to N-1 and then returns to zero, repeating the counting sequence.

The number of distinct states in the counter is N.

### Working Principle

1. The counter starts from an initial count value.
2. It increments at every active clock edge.
3. When the count reaches N-1, it resets to zero.
4. The counting sequence repeats continuously.

### Example: Mod-5 Counter

| Clock Pulse | Count |
|---|---|
| 0 | 0 |
| 1 | 1 |
| 2 | 2 |
| 3 | 3 |
| 4 | 4 |
| 5 | 0 |
| 6 | 1 |

### Verilog File

- `mod_n_counter.v` – Verilog implementation of the Mod-N counter.

## Repository Structure

```text
05-counters/
│
├── README.md
│
├── counter.v
├── mod_n_counter.v
│
└── simulation/
    ├── binary_counter_schematic.png
    ├── binary_counter_waveform.png
    ├── asynchronous_counter_schematic.png
    └── asynchronous_counter_waveform.png
```

## Tools and Technologies

- Verilog HDL
- Cadence Virtuoso
- Cadence simulation environment

## Verification

The counter designs can be verified by applying clock pulses and observing the output count sequence.

The binary counter and Mod-N counter are studied through their Verilog implementations and available simulation evidence.

Schematic and waveform screenshots are maintained in the simulation folder.

## Applications

- Digital clocks
- Frequency dividers
- Event counters
- Timing circuits
- Digital control systems
- Microprocessor and embedded systems

## Learning Outcomes

- Understanding sequential logic and counter operation.
- Learning binary counting sequences.
- Understanding Mod-N counting behaviour.
- Implementing counters using Verilog HDL.
- Understanding clock-driven state transitions.
- Verifying digital counter operation through simulation.

## Conclusion

The counter experiments provide practical understanding of sequential digital circuit design using Verilog HDL. They demonstrate how clock pulses can be used to generate binary counting sequences and implement counters with a predefined number of states.
