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

On 22 December, no VHDL modules had been written or simulated. By [Checkpoint 04](#checkpoint-04--reading-the-nand-waveform), the two-input NAND gate had passed all four binary cases in GHDL. See the [current implementation counts](PROGRESS.md#current-status).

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

## Checkpoint 03 — From transistors to VHDL

**26–29 December 2026** · [Worked NAND trace](#the-nand-experiment) · [Verification plan](#how-will-we-check-the-gate)

### What did the CMOS work buy us?

**Where does the charge come from?** At 01, the conducting PMOS controlled by A connects Y to VDD. At 11, the two NMOS channels provide the discharge path to ground. A and B control the channels. The supply provides the energy. Ordinary digital RTL assumes power is present. A logic type does not replace a supply pin.

**Why should different targets agree?** Both implementations must preserve the specified function for stable valid inputs. NAND universality means any Boolean function can be built from NANDs. Equivalence also applies to a non-universal gate such as AND.

**Does writing AND followed by NOT force two physical gates?** Both expressions can map to a single ASIC NAND cell or an FPGA lookup table. A four-input NAND and a tree of smaller gates may also map identically. Synthesis can optimize intermediate logic subject to the target, constraints and available resources. RTL delta counts cannot predict cell count, propagation delay or maximum clock frequency. A standalone NAND has no clock. A synchronous design needs timing analysis of implemented paths.

### Reading the first source file

| Question | Answer |
|---|---|
| What does the entity specify here? | The interface. A and B are input ports and Y is an output. Renaming the entity cannot turn NAND into AND. |
| Where is the function? | In the dataflow architecture. The expression `not (A and B)` drives Y. One entity may have several architectures. |
| What belongs before the architecture's `begin`? | Internal declarations such as signals and constants. Concurrent statements follow it. |
| Why group A and B? | They share a mode and type. In VHDL-2008 a semicolon separates adjacent port declarations. The semicolon after the closing parenthesis ends the port clause. |
| Are uppercase names different? | Basic identifiers are case-insensitive. Lowercase is a style choice. |
| Is port mapping the logic function? | Port mapping connects a particular instance's formal ports to signals in its surroundings. |
| How do the modelling styles differ? | Structural code describes instances and wiring, dataflow describes signal relationships and behavioral code can describe rules in a process. Styles can be mixed. Boolean operators can appear in several styles. |

A process runs concurrently with other processes. Its statements execute in order until it suspends. A process describing a multiplexer can still infer combinational circuitry. Sequential statements alone do not imply stored state.

### Who declared std_logic?

In `signal a : std_logic;` the author declares a signal named a. Its subtype already exists in the IEEE package. The number 1164 identifies the IEEE standard for multivalued logic.

- `library ieee;` makes the library name available. One may refer to `ieee.std_logic_1164.std_logic`.
- `use ieee.std_logic_1164.all;` lets the analyser resolve names such as `std_logic` directly where the clause applies, subject to naming conflicts. Scope concerns the region of a declaration. Visibility concerns which declaration a name can denote at a particular point.
- Compare Python's `math.sqrt` with `from math import sqrt`. Python binds names at runtime. C header inclusion is textual preprocessing. VHDL resolves declarations during analysis. This works without editor autocomplete and creates no gates.

**Type versus direction.** The port mode says which way information travels. The type says which values are permitted. The two values of `bit` suffice for ordinary binary data. The resolved subtype `std_logic` also models common simulation conditions.

| Value | Interpretation |
|---|---|
| U | Uninitialized |
| X | Forcing unknown, e.g. conflicting strong 0 and 1 drivers |
| 0, 1 | Forcing low and high |
| Z | High impedance |
| W | Weak unknown |
| L, H | Weak low and high |
| - | Don't care |

Resolution combines multiple drivers. A high-impedance driver can coexist with another active driver. These values do not calculate analogue charge retention, voltages or short-circuit current.

### What does GHDL know?

Analysis checks language rules. A valid NOR expression in an entity named NAND can pass. The library catalogue `work-obj08.cf` lists analysed units, source locations and dependencies. It can be regenerated. The name refers to the default working library and VHDL-2008 group. It is not a list of physical gates.

Elaboration builds the chosen top-level hierarchy and its connections. Simulation executes the model. Synthesis uses supported descriptions to build hardware logic, a separate task.

### How will we check the gate?

The testbench is outside the DUT (design under test) and contains an instance of it. No external ports are needed in this experiment. Declare changing signals inside the testbench architecture and map them to A, B and Y. The stimulus process drives A and B. The DUT drives actual Y. Assertions compare it with an independent expectation.

| A | B | Expected Y | Why? |
|---|---|---|---|
| 0 | 0 | 1 | Neither NMOS conducts |
| 0 | 1 | 1 | A breaks the path to ground |
| 1 | 0 | 1 | B breaks the path to ground |
| 1 | 1 | 0 | Both NMOS conduct |

A mistaken NOR passes 00 and 11. The mixed rows expose it. A test oracle supplies the expected answer, like an assertion in a software unit test. Copying the DUT's expression into the checker could repeat its bug. Two 32-bit operands already have 2⁶⁴ pairs before carry-in. Use edge cases and an independently widened arithmetic reference when exhaustive enumeration becomes impractical.

### Why have simulation time at all?

In transient CFD, solver iterations consume computer time while establishing a solution at one modelled instant. In VHDL, a simulator can likewise spend real time on several rounds of work at one timestamp. Delta cycles follow event scheduling rules. They are not numerical convergence iterations.

| Quantity | What it measures |
|---|---|
| Wall time | How long the computer spends running the simulation |
| Simulation time t | When a modelled event happens, e.g. 100 ns |
| Delta index δ | The order of simulation cycles at the same t |

A combinational experiment can finish at 0 ns. Time lets us model separated stimuli, delays and clocks. An ideal 100 MHz clock repeats every 10 ns. A rising edge is a LOW-to-HIGH transition and a falling edge is the reverse. Duty cycle is high time divided by period, so 50% gives 5 ns high per 10 ns. A data input can have an edge too. The simulator needs no circuit clock for delta cycles.

### Why does the simulator defer a signal update?

**Does it detect a dependency first?** The assignment rule applies even to unrelated signals. An ordinary zero-delay signal assignment evaluates its right side now and schedules a driver transaction for the next update at this timestamp. The running process continues until suspension. A variable assignment with `:=` changes the variable immediately.

**How can one CPU preserve concurrency?** In a single process executing `A <= B;` then `B <= A;` once, both reads see the current values. Starting at 01, the pending values are 10. Both take effect together after suspension. Immediate variable assignments in that order would instead give 11. The simulator need not recognize a swap. Two continuously active feedback assignments would be a different experiment.

**Where do dependencies matter?** A change in effective signal value is an event. It can wake a process sensitive to that signal. The concurrent assignment driving Y responds to A or B. Following dependencies backwards asks what Y needs. Following events forwards asks what to reevaluate. Independent calculations can run serially on a CPU while reading the same current signal values.

**What is zero delay?** It describes an assignment here. Omitting an explicit delay in an ordinary assignment schedules the new value with zero elapsed simulation time. A separate update cycle still occurs. With `after 2 ns` the transaction instead targets a later timestamp. The number of intermediate signal assignments can change delta depth even if synthesis produces the same hardware.

### The NAND experiment

Start with settled inputs 00 and output 1. In one stimulus process, schedule both inputs HIGH, then observe at P, Q, R and S. The gate has one concurrent output assignment and no explicit delay. These are hand predictions for direct signal connections.

| Point | Time | Relative delta | A | B | Y | What can be observed? |
|---|---|---|---|---|---|---|
| P | 100 ns | δ0 | 0 | 0 | 1 | Both inputs are scheduled. The process has not suspended. |
| Q | 100 ns | δ1 | 1 | 1 | 1 | After one zero-time wait the inputs have changed. The NAND evaluation and checker can run in either order. |
| R | 100 ns | δ2 | 1 | 1 | 0 | After the second zero-time wait the output has updated. |
| S | 110 ns | New timestamp | 1 | 1 | 0 | After a further 10 ns wait the settled result remains visible. |

Three observations at 100 ns span two delta advances. The first row labels our starting cycle. A zero-time wait resumes the process in the next cycle at the same time. It does not promise that all dependent logic has settled. A positive test interval allows zero-delay logic to settle and makes a waveform readable. It does not measure propagation delay.

**Inverter cross-check.** For `Y <= not A;` starting at A=0, Y=1, schedule A HIGH at 20 ns. The observed pairs (A,Y) are 01 immediately, 11 after one zero-time wait and 10 after two. Time stays at 20 ns. Three cascaded inverters with separate intermediate signals require three output update rounds after the input event. Putting all inversions into one expression takes one.

**Can time get stuck?** With X initialized to 0, the concurrent feedback assignment `X <= not X;` keeps producing new events at the same time. A simulator may stop at its delta limit. A simple self-assignment of a stable value would not cause that oscillation.

**Try next.** Insert a zero-time wait between scheduling A and B. Predict when each input changes and when Y first falls. Use reports at the observation points to distinguish events that a waveform viewer may collapse.

### Further reading

- [IEEE 1164 — multivalued logic](https://standards.ieee.org/ieee/1164/1767/)
- [VHDL reference manual — simulation cycle, section 12.6.4](https://rti.etf.bg.ac.rs/rti/ri5rvl/tutorial/TUTORIAL/IEEE/HTML/1076_12.HTM)
- [GHDL — library database](https://ghdl.github.io/ghdl/using/ImplementationOfVHDL.html#library-database)

## Checkpoint 04 — Reading the NAND waveform

### Which part drives each wire?

The [testbench](../testbench/nand_gate_tb.vhd) has no external ports. Its architecture declares three internal signals without port modes. The stimulus process drives `tb_A` and `tb_B`. The [gate](../rtl/gates/nand_gate.vhd) drives `tb_Y`. In `dut : entity work.nand_gate(dataflow)`, `dut` names this instance. In `Y => tb_Y`, the left name belongs to the gate and the right name belongs to the testbench. The port mode determines direction.

### Why does the 01 error occur at 20 ns?

Read each row horizontally in GTKWave. A high line within a row means 1 and a low line means 0. Read vertically at one instant to obtain the three values. Sample between transitions to avoid confusion about boundaries.

| Applied at | A B | Settled Y | Checked at | NOR experiment |
|---|---|---|---|---|
| 0 ns | 00 | 1 | 10 ns | Pass |
| 10 ns | 01 | 1 | 20 ns | Fails with 0 |
| 20 ns | 10 | 1 | 30 ns | Would fail, never reached |
| 30 ns | 11 | 0 | 40 ns | Would pass, never reached |
| 40 ns | 00 | 1 | No assertion | Return for display only |

The times in the first four columns describe the passing run. For each pair the testbench waits 10 ns before checking the result. At 20 ns it checks 01 before scheduling 10. Replacing AND with OR inside the negation still produces valid VHDL. The independent truth table detects the difference. With `--assert-level=error`, the first mismatch stops the run. A success note on its own cannot establish a pass if the simulator is configured to continue through errors.

### How does the VCD encode the result?

The [saved VCD](../simulations/nand_gate.vcd) uses a 1 fs timescale. Divide its integer timestamps by 1,000,000 to obtain ns. For example, `#30000000` means 30 ns. The header assigns short identifiers within the testbench and DUT scopes.

| Wire | Testbench ID | DUT ID |
|---|---|---|
| A | `!` | `$` |
| B | `"` | `%` |
| Y | `#` | `&` |

At 30 ns, `1"` sets the recorded B value to 1 and `0#` records Y falling to 0. A keeps its previous value. The leading character distinguishes a timestamp from a scalar value change. The VCD label `reg` alone says nothing about inferred flip-flops. In PowerShell, `Get-Content simulations/nand_gate.vcd -Tail 15` reads the last 15 text lines.

### Why did the first graph end at 30 ns?

The original run checked 11 at 40 ns but its last recorded signal change was at 30 ns. Returning the inputs to 00 after the final assertion made the 30–40 ns LOW interval visible. In the regenerated trace, the two inputs fall and Y rises at the same horizontal position. The simulator applies the input updates first, then updates Y in a later delta at 40 ns. Zooming in cannot separate those deltas in this VCD.

### Three rules worth revisiting

1. A zero-time wait resumes the process one delta later. If the testbench just scheduled both inputs, the gate may still need a second delta to update Y.
2. At 20 ns, scheduling transactions 10 ns and 3 ns ahead targets 30 ns and 23 ns. Waiting 10 ns and then waiting another 3 ns resumes the process at 30 ns and 33 ns.
3. A process without any suspension can prevent the update phase entirely. Zero-delay inverter feedback can instead keep advancing deltas without advancing time.

A combinational adder can also settle at one timestamp. The number of delta cycles depends on the model's signal dependencies. Comparing physical adder speeds requires implementation and timing data.
