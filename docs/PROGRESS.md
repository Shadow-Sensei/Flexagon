# Purpose 
Chronological development log and next milestones

# Development Log

## Day 0 — 22 December 2026

### Completed

- Established project objectives.
- Created and cloned the GitHub repository.
- Initialized project documentation.
- Verified GHDL, GTKWave and Git installations.
- Reviewed fundamental binary addition concepts.

### Implementation Status

- RTL modules implemented: 0
- Testbenches implemented: 0
- Instructions supported: 0
- Simulations completed: 0

### Next Milestone

Flexagon 01 — VHDL Fundamentals and First Simulation

- Understand VHDL source file structure.
- Understand libraries, entities and architectures.
- Implement a basic logic gate.
- Write a testbench.
- Simulate using GHDL.
- Inspect waveforms using GTKWave.

## 25 December 2026 — CMOS switch-level reasoning

- Traced the inverter and NAND by hand. Identified Y as the common output wire and distinguished voltage from continuous current in an open-ended wire.
- Reviewed the difference between gate control and channel current, the placement of X, and why a conducting NMOS alone may leave Y high. See [CMOS notes and misconceptions](KNOWLEDGE.md#25-december-2026--cmos-inverter-and-two-input-nand).
- Still to verify independently by redrawing the circuits and explaining how Y discharges at 11. The internal voltage at X needs a more detailed model than ideal switches.

### Implementation and next milestone

No RTL, testbench or simulation work in this checkpoint. Redraw the circuits, collect questions, then try a two-input NOR without a reference diagram. Once all four rows can be justified by tracing paths, move to the first VHDL gate and verify its truth table in GHDL. Detailed device physics can wait until it helps explain timing.
