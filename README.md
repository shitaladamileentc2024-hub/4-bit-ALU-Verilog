# 4-bit ALU using Verilog HDL

## Project Overview
This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs eight arithmetic and logical operations based on a 3-bit opcode.

## Objective
To design and simulate a 4-bit ALU and verify its functionality using a Verilog testbench.

## Tools and Technologies
- Verilog HDL
- EDA Playground
- Icarus Verilog Simulator
- EPWave Waveform Viewer

## ALU Operations

| Opcode | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | NOT |
| 110 | Left Shift |
| 111 | Right Shift |

## Design Specifications
- Input A: 4-bit
- Input B: 4-bit
- Opcode: 3-bit
- Result: 4-bit
- Carry: 1-bit

## Project Files
- `design.sv` – ALU design implementation.
- `testbench.sv` – Testbench for functional verification.
- `Simulation_output.png` – Console simulation results.
- `ALU_waveform.png` – Simulation waveform.

## Simulation and Verification
The design was simulated using Icarus Verilog on EDA Playground.

A total of 11 test cases were performed, including:
- All 8 ALU operations.
- Addition overflow conditions.
- Zero addition boundary condition.

All 11 test cases produced the expected outputs.

## Simulation Output
![Simulation Output](Simulation_output.png.png)



## Waveform
![ALU Waveform](ALU_waveform.png.png)

## Learning Outcomes
- Understanding of Verilog HDL.
- Combinational logic design.
- Use of always and case statements.
- Testbench development.
- Functional simulation and debugging.
- Waveform analysis.

## Conclusion
Successfully designed and simulated a 4-bit ALU using Verilog HDL. Verified all eight operations and additional boundary test cases through console output and waveform analysis.
