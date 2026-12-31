# Purpose
Project specifications, architecture, roadmap and planned directory structure.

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

- [x] VHDL fundamentals for a first gate and testbench
- [x] Verify two-input NAND logic with assertions and GTKWave
- [ ] Extend combinational logic to arithmetic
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

The [NAND simulation](KNOWLEDGE.md#checkpoint-04--reading-the-nand-waveform) established the verification workflow. Next, verify a half adder (four binary input pairs) and a one-bit full adder (eight input triples). First check carry propagation with four stages. Then chain 32 full adders by wiring each carry-out to the next carry-in. Check the 32-bit sum and final carry against a widened 33-bit reference calculation. This is a learning implementation. The final ALU architecture remains open.
