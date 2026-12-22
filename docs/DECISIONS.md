# Purpose 
Engineering decisions, alternatives considered and reasoning.

# Engineering Decision Log

## Decision Recording Policy

All significant engineering proposals shall be documented,
including rejected and deferred alternatives.

### Decision Status

- Proposed
- Accepted
- Rejected
- Deferred
- Superseded

### Decision Structure

- Decision ID and title
- Date
- Status
- Engineering problem
- Proposed solution
- Alternatives considered
- Rationale
- Trade-offs
- Conditions for reconsideration

Previous decisions shall be preserved to maintain
a chronological record of engineering reasoning.

## DEC-001 — Hardware Description Language

**Date:** 22 December 2026
**Status:** Accepted

### Engineering Problem

Which Hardware description language to use?

### Proposed Solution

Use VHDL as the primary hardware description language.

### Alternative Considered

SystemVerilog was considered, but VHDL was choosen because of it's explicitness.

### Rationale

Develop an understanding of concurrent hardware
description, explicit data types and RTL design.

### Trade-offs

1. Higher Verbosity 
2. SystemVerilog is very important in ASIC industry

### Conditions for reconsideration

Will continue the development on VHDL only.

---
