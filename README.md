# HW2 - Multicycle RISC-V Controller

This repository contains the implementation of a hierarchical multicycle RISC-V controller for ELE432 HW2.

## Files

- `controller.sv` : top-level controller module
- `maindec.sv` : main FSM decoder
- `aludec.sv` : ALU decoder
- `instrdec.sv` : instruction decoder
- `controller_testbench.sv` : provided testbench file
- `controller.tv` : provided test vectors
- `report.pdf` : homework report

## Tools

- Quartus
- Questa

## Simulation

Top design module:
- `controller`

Testbench module:
- `testbench`

The controller was simulated in Questa using the provided testbench and vector file.

## Result

The simulation completed successfully with:

- 40 test vectors
- 0 errors

## Git Link

This repository is submitted as the Git link for HW2.
