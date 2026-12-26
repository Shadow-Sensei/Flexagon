# Purpose
Concepts learned, misconceptions corrected and remaining knowledge gaps.

# Knowledge Log

This document tracks conceptual understanding,
misconceptions, discoveries and learning gaps.

## 22 December 2026 — Initial Assessment

### Previously Understood

- Basic digital logic gates.
- Binary addition.
- Basic intuition behind HDL concurrency.
- Definitions of VHDL modelling styles.

### Demonstrated Understanding

- Derived the half-adder sum using XOR.
- Derived the half-adder carry using AND.
- Identified the need for carry propagation
  in multi-bit addition.
- Recognized propagation delay as a limitation
  of cascaded adders.

### Misconceptions Identified

- VHDL was initially understood to support
  exclusively concurrent statements.

  Clarification: VHDL supports both concurrent
  and sequential statements.

### Topics to Explore

- VHDL syntax and semantics.
- Hardware description and synthesis.
- Signals and variables.
- Processes and sensitivity lists.
- Testbenches and simulation.
- Combinational and sequential circuits.
- Computer architecture.
- Timing analysis.

### Practical Experience

No VHDL modules written or simulated yet.

## 25 December 2026 — CMOS inverter and two-input NAND

### How does a gate choose its output voltage?

Start at the output wire Y. Trace a conducting path from Y to each supply rail. In a stable, valid input state, a complementary static CMOS gate connects Y to exactly one rail. A path to VDD drives HIGH. A path to ground drives LOW. Paths to both cause contention. With neither path, Y floats and its voltage can depend on earlier charge.

An inverter has a PMOS between VDD and Y and an NMOS between Y and ground. The input drives both insulated gates. The two switches share only Y, so they are not parallel. Parallel devices must share both endpoints.

### Deriving NAND from the LOW rows

Only 11 requires a path to ground. Both NMOS switches must conduct for that path to exist, so put them in series from Y through N_A, node X and N_B to ground. Either input being LOW must connect Y to VDD, so place P_A and P_B in parallel between VDD and Y. One fixed circuit must satisfy every row.

| A B | Path from Y to VDD | Path from Y to ground | Y | Internal node X |
|---|---|---|---|---|
| 00 | Both PMOS branches | None | HIGH | Isolated in the ideal model |
| 01 | P_A | Broken at N_A | HIGH | Ground through N_B |
| 10 | P_B | Broken at N_B | HIGH | Connected to Y through N_A in the switch model |
| 11 | None | N_A and N_B in series | LOW | Ground through N_B |

### Where does the current come from at 11?

Start at 01. P_A has charged the load capacitance at Y and N_B holds X near ground. Raise A to 1. P_A switches off and N_A switches on. The charge stored at Y can now discharge through both NMOS channels to ground. Once Y settles near ground, the path remains available with essentially zero steady current in the ideal unloaded circuit.

The driving circuit supplies the gate voltages. An NMOS conducts strongly when its gate is sufficiently positive relative to its source. With X near ground, N_A has a large gate-to-source voltage even though the pull-up is off. The insulated gate controls the channel. It does not supply the discharge current.

### Misconceptions and corrections

- **The output must come last.** Y is the junction whose voltage the next gate senses. Rotating the drawing changes no connections.
- **All four transistors must carry current.** An open switch matters because it blocks a path. An ON switch can carry zero current. In circuit terminology, closed means conducting and open means disconnected.
- **Both NMOS devices connect directly to ground.** Only N_B does. N_A connects Y to X. At 10, P_B drives Y high and N_A can charge X.
- **A logic level requires a continuous supply-to-ground current.** A voltage can persist without steady current. Load capacitance includes the next gates’ input capacitances, wiring and output device capacitances. These exist in both switch states. For a fixed capacitance, changing voltage requires a change in charge, ΔQ = C ΔV.
- **An ON NMOS always acts like a wire.** At 10, as an initially low X charges, V_GS of N_A falls. Strong charging weakens near VDD minus the threshold voltage. The earlier 4 V example assumed a 5 V supply and a constant 1 V threshold. It is an estimate for X, not a guaranteed voltage or the output Y.

### To check independently

Redraw the inverter and NAND. Explain 01 → 11 and 10 → 11 separately. Which device first provides a path from X to ground in each case? Then derive NOR from its LOW rows and check all four inputs.

## Checkpoint 2 — 26 December 2026

### Deriving a static CMOS gate

For Y = ¬F, build the NMOS path to ground from F. AND joins groups in series and OR joins groups in parallel. For the PMOS path to VDD, swap series and parallel at every level. Each PMOS conducts for a LOW input. When distributing a complement, swap AND and OR and complement each operand. Keep the parentheses until the grouping is clear.

| Exercise | Pull-down condition F | Pull-up condition Y |
|---|---|---|
| NOR | A + B | A′B′ |
| AOI21 | AB + C | (A′ + B′)C′ |
| OAI22 | (A + B)(C + D) | A′B′ + C′D′ |
| Five inputs | A(B + C) + DE | (A′ + B′C′)(D′ + E′) |

For AOI21, try A = 0, B = 1, C = 0. Y must be HIGH. Three series PMOS devices would leave Y floating because B blocks the only pull-up path. A single counterexample exposes the wiring error.

### Counting paths and estimating delay

- In the five-input exercise, the longest pull-up path crosses PB, PC and either PD or PE. Every pull-down path crosses two devices, either NA with NB or NC, or ND with NE. Count devices along one path. Five devices can be ON without forming a five-device stack.
- During a transition, current can divide among parallel paths. A lower resistance draws more current for the same voltage drop. At equilibrium, conducting branches can carry zero current.
- Wider devices generally reduce ON resistance and increase capacitance. The preceding gate drives the input capacitance. The output sees diffusion, wiring and downstream loads. Both logic gates and buffers can be sized. A buffer can isolate earlier logic from a large load.
- A four-input NAND and two AND2 gates feeding a NAND2 have the same truth table. The first has a deeper NMOS stack. The second adds stages. Neither input count nor gate count alone determines delay. The crossover at 1.5 times the internal capacitance came from an illustrative falling-edge RC model. It was never measured. A real comparison needs mapped cells, input slew, output load, wiring and operating conditions.

### Open question for the next session

What does a passing VHDL simulation establish about a physical prototype? An ordinary RTL simulation checks the behavior described for the applied stimuli. It does not automatically model transistor widths or routing delay. Synthesis maps supported descriptions to resources such as FPGA lookup tables or ASIC standard cells. Placement, routing and timing analysis address the physical implementation. Revisit this distinction with the same four-input NAND before writing the first gate.
