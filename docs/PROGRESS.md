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

## Checkpoint 2 — 26 December 2026

- Redrew the inverter and NAND and derived NOR independently. Worked through AOI21, OAI22 and a five-input compound gate. Corrected De Morgan grouping and distinguished maximum stack depth from the total number of devices.
- Compared two four-input NAND implementations by hand. Reviewed current division, sizing, buffering and load-dependent delay. See [Checkpoint 2 notes](KNOWLEDGE.md#checkpoint-2--26-december-2026).
- No processor architecture changes. The target hardware remains open. No RTL, testbench, simulation, synthesis or hardware verification completed in this checkpoint.

### Resume here

Explain why the same VHDL description can be simulated or synthesized and how an FPGA and ASIC might implement it differently. Then predict the four rows of a two-input NAND, write the entity and architecture in VS Code, and build a self-checking testbench. Run all four cases in GHDL and inspect the waveform in GTKWave. The developer writes and commits the implementation, tests and waveforms.

## Checkpoint 03 — 29 December 2026

### Completed locally

- Wrote the NAND entity with two inputs and one output, then a dataflow architecture using `not (A and B)`. Corrected the spelling of `architecture`. The shared GHDL catalogue lists both design units.
- Recovered the local decision log after an overwrite. Discussed keeping generated GHDL catalogues out of Git.
- Predicted the NAND transition from 00 to 11 through two zero-time waits. The [worked trace](KNOWLEDGE.md#checkpoint-03--from-transistors-to-vhdl) explains why A and B update together, why Y follows and why the final timestamp is 110 ns.

### Verification status

The source was analysed locally. No passing testbench, waveform, synthesis or hardware timing result has been reported. The NAND and testbench are absent at their planned paths on main at this checkpoint. The trace is a prediction, not a simulator log.

### Resume here

1. Write a portless `nand_gate_tb` with three internal signals. Instantiate `work.nand_gate(dataflow)` and connect its ports.
2. Check 00, 01, 10 and 11 against independent expected values. Allow settling before each assertion. Run in GHDL and inspect the waveform in GTKWave.
3. Derive and verify the half adder, then the full adder. Build a 32-bit ripple-carry adder and test long carry propagation, carry-out and carry-in.
4. Recheck understanding by moving a zero-time wait between the two input assignments. Predict the first delta in which each input changes.

The developer writes and commits the implementation and verification files. No change to the RV32I subset or single-cycle target.
