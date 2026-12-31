# Flexagon

Flexagon is a project to build a 32-bit single-cycle RISC-V processor in VHDL, starting with individual gates and working toward a subset of RV32I.

## First verified circuit

The [two-input NAND gate](rtl/gates/nand_gate.vhd) passed all four binary cases in GHDL. The [self-checking testbench](testbench/nand_gate_tb.vhd) also caught a temporary NOR implementation at 20 ns on input 01. The [saved waveform](simulations/nand_gate.vcd) shows the restored NAND through 40 ns.

## Reproduce the simulation

Run these commands from the repository root with GHDL and GTKWave installed. Use a separate waveform filename to preserve the checked-in example.

```powershell
ghdl -a --std=08 rtl/gates/nand_gate.vhd
ghdl -a --std=08 testbench/nand_gate_tb.vhd
ghdl -e --std=08 nand_gate_tb
ghdl -r --std=08 nand_gate_tb --assert-level=error --vcd=nand_local.vcd
gtkwave nand_local.vcd
```

Expect a completion note at 40 ns with no assertion errors. In GTKWave, select `nand_gate_tb`, append `tb_a`, `tb_b` and `tb_y`, then choose Zoom Fit. At 35 ns both inputs should be high and Y low. Leave the generated `nand_local.vcd` out of your commit.

## Continue the build

- [Checkpoint 04 and the half-adder exercise](docs/PROGRESS.md#checkpoint-04--first-hardware-verification)
- [How to read the NAND waveform](docs/KNOWLEDGE.md#checkpoint-04--reading-the-nand-waveform)
- [Processor scope and roadmap](docs/FLEXAGON.md)
- [Engineering decisions and alternatives](docs/DECISIONS.md)
