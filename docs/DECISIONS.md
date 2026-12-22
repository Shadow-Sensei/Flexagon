# Purpose 
Engineering decisions, alternatives considered and reasoning.

# Engineering Decision Log

## DEC-001 — Hardware Description Language

**Date:** 22 December 2026
**Status:** Accepted

### Decision

Use VHDL as the primary hardware description language.

### Rationale

Develop an understanding of concurrent hardware
description, explicit data types and RTL design.

---

## DEC-002 — Processor Architecture

**Date:** 22 December 2026
**Status:** Accepted

### Decision

Implement a 32-bit single-cycle RISC-V processor
supporting a subset of RV32I.

### Rationale

A single-cycle implementation provides a manageable
starting point for understanding datapaths, control
signals and instruction execution.

### Trade-offs

- Simpler control logic.
- Clock period constrained by the longest
  combinational path.
- Limited performance compared with a well-designed
  pipelined implementation.

---

## DEC-003 — Development Methodology

**Date:** 22 December 2026
**Status:** Accepted

### Decision

Follow a bottom-up design methodology.

### Rationale

Design and verify individual hardware components
before integrating them into larger subsystems.

---

## DEC-004 — Repository Organization

**Date:** 22 December 2026
**Status:** Accepted

### Decision

Introduce directories and source files incrementally
as their respective components are developed.
