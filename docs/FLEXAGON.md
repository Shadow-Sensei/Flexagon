# Purpose
Project Specifications, architechture, roadmap and planned directory structure.

# Project Flexagon

**Started:** 22 December 2026
**Status:** Active development

## Objective

Design, implement and verify a 32-bit single-cycle
RISC-V processor from first principles using VHDL.

## Target Specifications

| Parameter | Specification |
|---|---|
| Architecture | RISC-V |
| Instruction Set | Subset of RV32I |
| Data Width | 32 bits |
| Microarchitecture | Single-cycle |
| Language | VHDL |
| Simulator | GHDL |
| Waveform Analyzer | GTKWave |

## Development Roadmap

- [ ] VHDL fundamentals
- [ ] Combinational logic
- [ ] Half adder and full adder
- [ ] N-bit arithmetic circuits
- [ ] Arithmetic Logic Unit
- [ ] Sequential logic
- [ ] Register file
- [ ] RISC-V instruction encoding
- [ ] Instruction decoder
- [ ] Control unit
- [ ] Program counter
- [ ] Instruction and data memory
- [ ] Datapath integration
- [ ] Processor verification
- [ ] Assembly program execution

## Proposed Repository Structure

    Flexagon/
    ├── README.md
    ├── docs/
    │   ├── FLEXAGON.md
    │   ├── PROGRESS.md
    │   ├── KNOWLEDGE.md
    │   └── DECISIONS.md
    ├── rtl/
    │   ├── gates/
    │   ├── alu/
    │   ├── registers/
    │   ├── control/
    │   ├── memory/
    │   └── core/
    ├── testbench/
    ├── simulations/
    └── programs/

Directories will be introduced as development progresses.

## First arithmetic milestone

Start with a self-checking NAND simulation. Then verify a half adder (four binary input pairs) and a one-bit full adder (eight input triples). Chain 32 full adders by wiring each carry-out to the next carry-in. Check the 32-bit sum and final carry against a widened 33-bit reference calculation. This is a learning implementation. The final ALU architecture remains open.
