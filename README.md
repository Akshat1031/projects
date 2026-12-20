# Projects

A growing collection of my hardware design, computer architecture, digital logic, and RTL verification projects—built and maintained by **Akshat Patel**, a second-year B.Tech Electronics and Communication Engineering (ECE) student at **Sardar Vallabhbhai National Institute of Technology (SVNIT), Surat**.

Each project lives in its own self-contained folder with RTL source files, testbenches, simulation/schematic artifacts, and a dedicated `README.md` covering architecture details and build instructions.

## Repository Structure

```text
projects/
├── README.md        # Repository index and project roadmap
└── 8bit_cpu/        # 8-bit SAP-1 CPU in Verilog (simulated & verified)
```

## Current Projects

| Folder | Project | Status | Stack | Summary |
| :--- | :--- | :--- | :--- | :--- |
| [`8bit_cpu/`](./8bit_cpu) | **8-Bit SAP-1 CPU** | Completed (RTL & Simulation) | Verilog, Icarus Verilog, GTKWave, Yosys | Modular 9-block SAP-1 processor over a shared 8-bit tri-state bus with a `T1`–`T6` one-hot FSM, dual PROGRAM/RUN RAM interface, 5-instruction ISA (`LDA`, `ADD`, `SUB`, `OUT`, `HLT`), and self-checking testbench verified on `15 + 27 − 12 = 30` (`0x1E`). |

### Highlight: [`8bit_cpu`](./8bit_cpu)

* **Architecture:** Program Counter, Input/MAR mux, 16×8 RAM, Instruction Register, Accumulator, Register B, combinational adder/subtractor ALU, Output Register, and 12-signal Control Unit integrated in `main.v`
* **Verification:** End-to-end simulation in Icarus Verilog with cycle-by-cycle GTKWave waveforms covering PROGRAM mode writes, `T1`–`T6` instruction execution, tri-state bus transitions, and `HLT` freeze behavior
* **Next Milestone:** ISA extensions (`JMP`, `JZ`, `JC`, `LDI`) with a status flags register

## In Progress & Planned Projects

Upcoming additions planned for this repository as work progresses across digital architecture and RTL verification:

| Project | Stage | Focus Areas |
| :--- | :--- | :--- |
| **8-Bit SAP-1 CPU — ISA Extensions** | Planned | Flags register plus conditional branching and immediate loads (`JMP`, `JZ`, `JC`, `LDI`) |
| **16-Bit General-Purpose Register File** | In Progress | Multi-register block (`A`, `B`, `C`, `D`, `SP`, `BP`, `SI`, `DI`) in Verilog |
| **32-Bit Pipelined RISC-V (`RV32I`) Core** | Planned | Staged datapath, pipeline control, hazard handling, and functional verification |
| **SystemVerilog & UVM Verification Suite** | Planned | Constrained-random stimulus, assertions, and functional coverage |
| **Lightweight Crypto Accelerator (`Ascon-AEAD128`)** | Planned | Custom RTL datapath design and functional verification in Verilog/SystemVerilog |

## Tools & Environment

* **HDLs & Languages:** Verilog, SystemVerilog, C, Python
* **Simulation & Verification:** Icarus Verilog (`iverilog`, `vvp`), Verilator, cocotb, GTKWave
* **RTL Schematics & Prototyping:** Yosys, Graphviz, Vivado, LTspice, Scilab, Digital (H. Neemann)
* **Environment:** Ubuntu 24.04 LTS, Git / GitHub, VS Code

## Navigating a Project

Clone the repository and step into any project folder to follow its dedicated `README.md`:

```bash
git clone [https://github.com/Akshat1031/projects.git](https://github.com/Akshat1031/projects.git)
cd projects/8bit_cpu
```

## Profile

* **GitHub:** [github.com/Akshat1031](https://github.com/Akshat1031)
