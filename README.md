# Research-Inspired Circular FIFO RTL Design and Verification

## Overview

This project presents a research-inspired synchronous Circular FIFO RTL implementation based on concepts studied from an IEEE asynchronous low-latency FIFO architecture paper.

The project focuses on:
- Circular buffer architecture
- Direct indexed memory access
- Pointer wraparound logic
- Modular RTL design
- FIFO verification and debugging
- Low-latency architecture concepts

Instead of implementing the complete transistor-level asynchronous architecture from the paper, this project develops a practical synchronous RTL interpretation suitable for FPGA/ASIC learning and verification-oriented design practice.

---

## IEEE Paper Reference

The original IEEE paper used as architectural inspiration is included inside the `docs/` folder.

Main concepts studied from the paper:
- Circular asynchronous FIFO architecture
- Direct-access storage organization
- Reduced latency design
- Stage-independent critical path concept
- Efficient FIFO scalability

---

## Key Features

- Parameterized FIFO architecture
- Circular pointer logic
- Wraparound support
- Full and empty detection
- Overflow and underflow protection
- Simultaneous read/write handling
- Modular RTL structure
- Verification-oriented design
- Waveform-based debugging

---

## Architecture Concept

Traditional FIFO implementations may experience:
- increasing latency with FIFO depth
- serial stage dependency
- propagation overhead

This project adopts circular buffer concepts inspired by the IEEE paper:
- data remains in fixed memory locations
- pointers move circularly
- memory is reused efficiently
- no physical data shifting required

The RTL implementation uses:
- indexed memory access
- circular pointers
- synchronous control logic

instead of transistor-level asynchronous protocols.

---

## Project Structure

```text
research-circular-fifo/
│
├── docs/
│   ├── ieee_paper.pdf
│   ├── architecture_notes.md
│   └── comparison_notes.md
│
├── results/
│   ├── simulation_results.md
│   └── observations.md
│
├── rtl/
│   ├── fifo_top.v
│   ├── pointer_logic.v
│   ├── memory_array.v
│   └── controller.v
│
├── tb/
│   └── tb_fifo.v
│
├── waveforms/
│   ├── basic_operation.png
│   ├── overflow_test.png
│   ├── underflow_test.png
│   ├── simultaneous_rw.png
│   └── wraparound_test.png
│
├── fifo.vcd
└── README.md
```

---

## RTL Modules

### fifo_top.v
Top-level integration module connecting:
- pointer logic
- memory array
- controller logic

### pointer_logic.v
Implements:
- write pointer
- read pointer
- circular wraparound logic

### memory_array.v
Implements FIFO storage memory and indexed data access.

### controller.v
Handles:
- fifo_count
- full detection
- empty detection
- operation control

### tb_fifo.v
Verification testbench for FIFO validation.

---

## Verification Performed

The FIFO was verified for:

### Basic FIFO Operation
- Correct write/read functionality
- FIFO ordering validation

### Overflow Verification
- Write blocked when FIFO full

### Underflow Verification
- Read blocked when FIFO empty

### Simultaneous Read/Write
- Concurrent operations handled correctly

### Wraparound Verification
- Circular pointer reuse validated successfully

### Reset Verification
- FIFO restored correctly after reset

Waveforms were analyzed using GTKWave.

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- VS Code
- Git/GitHub

---

## How To Run Simulation

### Compile

```bash
iverilog -o fifo_sim fifo_top.v pointer_logic.v memory_array.v controller.v tb_fifo.v
```

### Run Simulation

```bash
vvp fifo_sim
```

### Open Waveform

```bash
gtkwave fifo.vcd
```

---

## Key Learning Outcomes

This project improved understanding of:
- FIFO architecture
- Circular buffers
- Pointer management
- Hardware verification
- Corner-case debugging
- Modular RTL design
- Low-latency architecture concepts
- Waveform analysis

---

## Important Note

This project is a research-inspired synchronous RTL implementation and does not fully implement the asynchronous transistor-level handshake circuitry described in the original IEEE paper.

The primary focus of this project is:
- architecture understanding
- RTL implementation
- verification methodology
- debugging and validation

---

## Future Improvements

Possible future enhancements:
- SystemVerilog assertions
- Randomized verification
- Functional coverage
- FPGA implementation
- UVM-based verification environment

---

## Author

Ragul D.
M.Tech VLSI and Embedded Systems