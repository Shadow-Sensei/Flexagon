# Flexagon development log

## Current status

**31 December 2026 · Checkpoint 04 verified · Checkpoint 05 in progress**

| Metric | Count | Evidence |
|---|---:|---|
| RTL modules implemented | 1 | [Two-input NAND gate](../rtl/gates/nand_gate.vhd) |
| Self-checking testbenches | 1 | [NAND testbench](../testbench/nand_gate_tb.vhd) |
| Passing simulations with saved waveforms | 1 | [NAND trace through 40 ns](../simulations/nand_gate.vcd) |
| Binary input cases passed | 4/4 | 00, 01, 10 and 11 |
| RV32I instructions implemented | 0 | Processor datapath and control are pending. |

The simulation count covers distinct passing examples saved in the repository. The testbench also caught a deliberately substituted NOR gate at 20 ns. See [Checkpoint 04](#checkpoint-04--first-hardware-verification) for the test results.

**Next step** — [Derive the half adder](#checkpoint-05--from-gates-to-arithmetic), then write the VHDL and check both outputs for all four input pairs. No adder has been verified yet.

## Day 0 — 22 December 2026

### Completed

- Established project objectives.
- Created and cloned the GitHub repository.
- Initialized project documentation.
- Verified GHDL, GTKWave and Git installations.
- Reviewed fundamental binary addition concepts.

### Starting counts on 22 December 2026

- RTL modules implemented: 0
- Testbenches implemented: 0
- Instructions supported: 0
- Simulations completed: 0

### Planned on Day 0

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

### Next steps at this checkpoint

Explain why the same VHDL description can be simulated or synthesized and how an FPGA and ASIC might implement it differently. Then predict the four rows of a two-input NAND, write the entity and architecture in VS Code, and build a self-checking testbench. Run all four cases in GHDL and inspect the waveform in GTKWave. The developer writes and commits the implementation, tests and waveforms.

## Checkpoint 03 — 29 December 2026

### Completed locally

- Wrote the NAND entity with two inputs and one output, then a dataflow architecture using `not (A and B)`. Corrected the spelling of `architecture`. The shared GHDL catalogue lists both design units.
- Recovered the local decision log after an overwrite. Discussed keeping generated GHDL catalogues out of Git.
- Predicted the NAND transition from 00 to 11 through two zero-time waits. The [worked trace](KNOWLEDGE.md#checkpoint-03--from-transistors-to-vhdl) explains why A and B update together, why Y follows and why the final timestamp is 110 ns.

### Verification status

The source was analysed locally. No passing testbench, waveform, synthesis or hardware timing result has been reported. The NAND and testbench are absent at their planned paths on main at this checkpoint. The trace is a prediction, not a simulator log.

### Next steps at this checkpoint

1. Write a portless `nand_gate_tb` with three internal signals. Instantiate `work.nand_gate(dataflow)` and connect its ports.
2. Check 00, 01, 10 and 11 against independent expected values. Allow settling before each assertion. Run in GHDL and inspect the waveform in GTKWave.
3. Derive and verify the half adder, then the full adder. Build a 32-bit ripple-carry adder and test long carry propagation, carry-out and carry-in.
4. Recheck understanding by moving a zero-time wait between the two input assignments. Predict the first delta in which each input changes.

The developer writes and commits the implementation and verification files. No change to the RV32I subset or single-cycle target.

## Checkpoint 04 — First hardware verification

**31 December 2026** · [Implementation ac14574](https://github.com/Shadow-Sensei/Flexagon/commit/ac1457464367f41eea110dc7c286f939520f6513)

### What passed

- The developer wrote a portless testbench, connected the three internal signals to the NAND instance and checked all four binary combinations with assertions in GHDL.
- A temporary change from AND to OR inside the negation turned NAND into NOR. The 00 check passed. The 01 assertion failed at 20 ns as expected. GHDL stopped on that error.
- The developer restored NAND and regenerated the waveform. The [committed VCD](../simulations/nand_gate.vcd) agrees with the NAND truth table at all four input pairs and shows the return to 00 at 40 ns. The testbench and DUT signals match at each recorded timestamp.
- The commit includes the RTL, testbench, passing waveform and root `.gitignore`. The [run instructions](../README.md#reproduce-the-simulation) use a separate output file.

### Verification boundary

One combinational block has passed exhaustive binary functional simulation. Other logic states, synthesized hardware, physical timing and processor instructions remain unverified. The 10 ns spacing is a test choice. See the [trace and timing notes](KNOWLEDGE.md#checkpoint-04--reading-the-nand-waveform).

## Checkpoint 05 — From gates to arithmetic

Start with pencil and paper. For each pair of one-bit inputs, write their sum as a two-bit binary number. Which column is the sum bit and which is the carry? Derive each Boolean expression independently before writing VHDL.

Verify all four half-adder cases, then all eight one-bit full-adder cases. Check a four-stage ripple chain before scaling to 32 bits. Compare against a widened reference that preserves carry-out. Carry-lookahead and Kogge–Stone remain candidates for later comparison.
