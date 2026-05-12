# Architecture Notes

## Traditional FIFO Problems

Traditional serial FIFOs may experience:
- increasing latency with depth
- propagation delays
- serial stage dependency

## Circular FIFO Concept

Circular FIFO architecture avoids unnecessary data shifting.

Instead:
- memory locations are reused circularly
- pointers move through storage locations
- data remains in fixed memory positions

## Paper Inspiration

The IEEE paper proposed:
- circular asynchronous architecture
- direct-access storage
- common bus connectivity
- reduced latency critical path

## RTL Interpretation

This project implements:
- synchronous circular FIFO
- direct indexed memory access
- parameterized RTL architecture
- modular verification-oriented design

instead of transistor-level asynchronous circuitry.