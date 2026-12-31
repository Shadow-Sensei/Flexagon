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

## DEC-002 — Processor Architecture

**Date:** 22 December 2026

**Status:** Accepted

### Engineering Problem

How can we trace a complete instruction from fetch to its effect on processor state?

### Proposed Solution

Build a 32-bit single-cycle RISC-V core that implements a subset of RV32I.

### Alternatives Considered

**Deferred — Pipelining.** Overlapping instructions would introduce pipeline registers and hazards before we have verified the basic datapath.

### Rationale

A single-cycle design lets us follow the control signals and data for one instruction between consecutive active clock edges.

### Trade-offs

Control is simpler, but the slowest register-to-register path limits the clock frequency. Even short instructions use the full clock period.

### Conditions for Reconsideration

Revisit pipelining once the core runs verified programs and timing analysis identifies a performance bottleneck.

---

## DEC-003 — Bottom-Up Development

**Date:** 22 December 2026

**Status:** Accepted

### Engineering Problem

How can we isolate faults when several processor components interact?

### Proposed Solution

Design and simulate each component before integrating it into a larger subsystem. Start with gates and adders, then use them to build the arithmetic logic unit.

### Alternatives Considered

**Rejected for the first build — Integrating the whole processor before testing individual blocks.** A wrong result could originate in several untested components.

### Rationale

A small testbench can check every input combination of a one-bit adder. Those tests remain useful when the adder becomes part of a wider circuit.

### Trade-offs

Component tests take time and cannot catch every wiring or control error. We still need integration tests.

### Conditions for Reconsideration

Introduce an early top-level prototype if interface mismatches repeatedly delay integration.

---

## DEC-004 — Repository Organization

**Date:** 22 December 2026

**Status:** Accepted

### Engineering Problem

How should the repository distinguish planned components from implemented work?

### Proposed Solution

Keep the proposed directory tree in [FLEXAGON.md](FLEXAGON.md). Add each directory when its first file is needed.

### Alternatives Considered

**Rejected — Creating the entire proposed tree with placeholder files.** Empty scaffolding would add maintenance work as the design evolves.

### Rationale

The roadmap shows where the project is heading. The files in the repository show what exists today.

### Trade-offs

The layout stays small, but contributors must consult the roadmap to see where a new module belongs.

### Conditions for Reconsideration

Create a shared directory structure in advance if build scripts or parallel development require stable paths.

---

## DEC-005 — Integrated Learning Methodology

**Date:** 22 December 2026

**Status:** Accepted

### Engineering Problem

How can we connect digital electronics, VHDL and computer architecture while building the processor?

### Proposed Solution

Start each milestone with a hardware problem. Derive the circuit, predict its behavior, write the VHDL in VS Code, then compare simulation results with the prediction.

### Alternatives Considered

**Rejected as the primary approach — Separate theory and syntax courses.** Completing all of digital electronics first would delay practical feedback. Studying VHDL in isolation would leave the hardware behind each statement unclear.

### Rationale

For example, deriving a half-adder truth table gives us both the logic equations and the expected outputs for its testbench.

### Trade-offs

Each milestone may take longer. Topics outside the immediate design can be missed, so record open questions in [KNOWLEDGE.md](KNOWLEDGE.md).

### Conditions for Reconsideration

Pause for a focused fundamentals lesson when a missing concept prevents an independent prediction or an explanation of a waveform.

---

## DEC-006 — Documentation and Repository Responsibilities

**Date:** 22 December 2026

**Status:** Accepted

### Engineering Problem

How can we keep project records current while preserving hands-on practice with Git and hardware development?

### Proposed Solution

At each Flexagon checkpoint, the assistant summarizes the proposed Markdown changes and asks once for approval of the batch. After approval, the assistant edits, commits, pushes and verifies only the approved Markdown files. The developer handles all code, testbench and waveform commits and pushes.

### Alternatives Considered

**Rejected — Manual updates to every Markdown file.** Writing the first decision took time away from hardware work.

**Rejected — Delegating all commits.** The developer wants direct practice reviewing and committing implementation changes.

### Rationale

One review per documentation batch gives the developer control over the record while reducing repetitive editing.

### Trade-offs

Documentation commits depend on repository access. After a remote documentation update, the developer needs to synchronize the local checkout.

### Conditions for Reconsideration

Revisit the division of work if repository permissions, collaboration needs or Git learning goals change.

---

## DEC-007 — Generated GHDL library catalogues

**Date** 29 December 2026  
**Status** Accepted for the local workflow

### Engineering problem

GHDL creates a library catalogue during analysis. The catalogue can change even when the logical function stays the same.

### Proposed solution

Use `*-obj*.cf` in the root `.gitignore` for generated catalogues. Preserve source files, testbenches and selected verification waveforms. The developer manages the ignore file separately.

### Alternatives considered

- **Deferred at setup** — Adding an ignore file before the first generated artifact existed.
- **Rejected** — Tracking catalogues that can be regenerated by analysing the sources.

### Rationale and trade-offs

The rule avoids machine-specific changes. Each fresh checkout must analyse its own sources. The pattern also matches any unrelated files with that naming convention.

### Conditions for reconsideration

Narrow the pattern if it matches an intended project file. Revisit when builds move into a dedicated output directory.

---

## DEC-008 — Self-checking tests for combinational blocks

**Date** 31 December 2026  
**Status** Accepted for the first gate and arithmetic exercises

### Engineering problem

A valid expression can implement the wrong truth table. Manual waveform inspection alone can miss an error or obscure the final input interval.

### Proposed solution

Check independently predicted outputs with assertions after a settling interval. Run GHDL with `--assert-level=error`. Inspect selected traces in GTKWave. Keep the passing NAND VCD as a worked example and generate experimental traces under separate names.

### Alternatives considered

- **Rejected as the only check** — Relying on successful analysis or visual inspection.
- **Rejected for the NAND checker** — Duplicating the implementation expression to calculate expected values. An identical mistake could survive both copies.
- **Deferred for larger arithmetic blocks** — Exhaustive enumeration becomes impractical at 32 bits. Use a widened reference and targeted carry cases.

### Rationale and trade-offs

The temporary NOR fault failed at 01 even though 00 passed. Four explicit cases are easy to audit. The 10 ns interval makes each case readable but does not characterize gate delay. Generated traces can create noisy diffs, so preserve only useful examples.

### Conditions for reconsideration

Revisit sampling when introducing clocked logic or explicit delays. Use a scalable checker when individual truth-table rows become hard to maintain.
