# 8-Bit SAP-1 CPU in Verilog

A modular 8-bit **SAP-1 (Simple-As-Possible)** processor implemented from scratch in Verilog HDL, verified end-to-end with **Icarus Verilog** and **GTKWave**, and prepared for open-source RTL-to-GDSII synthesis with **Yosys** and **OpenLane 2 (Sky130)**.

## Architecture Overview

The CPU consists of **9 submodules** wired together inside `main.v` over a shared **8-bit tri-state bus (`bus[7:0]`)** and coordinated by a 6-state one-hot ring-counter FSM (`T1`–`T6`).

### Top-Level Ports (`main.v`)

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock |
| `rst` | Input | 1 | Synchronous active-high reset |
| `prog` | Input | 1 | Mode select (`1` = PROGRAM mode, `0` = RUN mode) |
| `wp` | Input | 1 | RAM write enable used while programming |
| `progadd` | Input | 4 | Manual RAM address in PROGRAM mode |
| `progdata` | Input | 8 | Manual instruction/data byte written to RAM |
| `disp` | Output | 8 | Output register display value |

### Modules

| File | Module | Role |
| :--- | :--- | :--- |
| `pc.v` | `pc` | 4-bit Program Counter (`0x0`–`0xF`); drives `bus[3:0]` when `pcwr = 1` |
| `ipmar.v` | `ipmar` | Input & Memory Address Register; muxes runtime `mar[3:0]` and `progadd[3:0]` |
| `ram.v` | `ram` | 16 × 8-bit RAM; supports synchronous writes and tri-state reads onto `bus[7:0]` |
| `instreg.v` | `instreg` | Splits fetched byte into `opcode` (`[7:4]`) and tri-stated `oprand` (`[3:0]`) |
| `accumalator.v` | `accumalator` | 8-bit Accumulator feeding the ALU (`aluin`) and tri-state bus output |
| `regb.v` | `regb` | 8-bit B Register holding the second ALU operand |
| `alu.v` | `alu` | Combinational 8-bit adder/subtractor (`op = 0`: ADD, `op = 1`: SUB) with tri-state output |
| `opreg.v` | `opreg` | 8-bit Output Register driving `disp[7:0]` continuously |
| `cntrlreg.v` | `cntrlreg` | `T1`–`T6` one-hot ring-counter control unit generating 12 control signals |
| `main.v` | `main` | Top-level structural integration connecting all 9 blocks |
| `tb.v` | `tb` | Self-checking testbench exercising PROGRAM and RUN modes |

### Control Signal Polarity

All 12 control signals follow a single convention to prevent bus contention and stale writes (default inactive control word: `12'b001010100011`):

| Group | Signals | Active State | Inactive Default |
| :--- | :--- | :--- | :--- |
| **Register Loads** | `marload`, `irload`, `accload`, `bload`, `oload` | `0` (active-low) | `1` |
| **Bus Enables** | `pcwr`, `ramwr`, `irwr`, `accwr`, `aluwr` | `1` (active-high) | `0` |
| **PC & ALU Control** | `pcinc`, `op` (`0` = ADD, `1` = SUB) | `1` (active-high) | `0` |

## Instruction Set

Each instruction is 8 bits wide: `{opcode[3:0], addr[3:0]}` using direct 4-bit memory addressing (`0x0`–`0xF`).

| Mnemonic | Opcode | Format | Operation |
| :--- # 8-Bit SAP-1 CPU in Verilog

A modular 8-bit **SAP-1 (Simple-As-Possible)** processor implemented from scratch in Verilog HDL, verified end-to-end with **Icarus Verilog** and **GTKWave**, and prepared for open-source RTL-to-GDSII synthesis with **Yosys** and **OpenLane 2 (Sky130)**.

## Architecture Overview

The CPU consists of **9 submodules** wired together inside `main.v` over a shared **8-bit tri-state bus (`bus[7:0]`)** and coordinated by a 6-state one-hot ring-counter FSM (`T1`–`T6`).

### Top-Level Ports (`main.v`)

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock |
| `rst` | Input | 1 | Synchronous active-high reset |
| `prog` | Input | 1 | Mode select (`1` = PROGRAM mode, `0` = RUN mode) |
| `wp` | Input | 1 | RAM write enable used while programming |
| `progadd` | Input | 4 | Manual RAM address in PROGRAM mode |
| `progdata` | Input | 8 | Manual instruction/data byte written to RAM |
| `disp` | Output | 8 | Output register display value |

### Modules

| File | Module | Role |
| :--- | :--- | :--- |
| `pc.v` | `pc` | 4-bit Program Counter (`0x0`–`0xF`); drives `bus[3:0]` when `pcwr = 1` |
| `ipmar.v` | `ipmar` | Input & Memory Address Register; muxes runtime `mar[3:0]` and `progadd[3:0]` |
| `ram.v` | `ram` | 16 × 8-bit RAM; supports synchronous writes and tri-state reads onto `bus[7:0]` |
| `instreg.v` | `instreg` | Splits fetched byte into `opcode` (`[7:4]`) and tri-stated `oprand` (`[3:0]`) |
| `accumalator.v` | `accumalator` | 8-bit Accumulator feeding the ALU (`aluin`) and tri-state bus output |
| `regb.v` | `regb` | 8-bit B Register holding the second ALU operand |
| `alu.v` | `alu` | Combinational 8-bit adder/subtractor (`op = 0`: ADD, `op = 1`: SUB) with tri-state output |
| `opreg.v` | `opreg` | 8-bit Output Register driving `disp[7:0]` continuously |
| `cntrlreg.v` | `cntrlreg` | `T1`–`T6` one-hot ring-counter control unit generating 12 control signals |
| `main.v` | `main` | Top-level structural integration connecting all 9 blocks |
| `tb.v` | `tb` | Self-checking testbench exercising PROGRAM and RUN modes |

### Control Signal Polarity

All 12 control signals follow a single convention to prevent bus contention and stale writes (default inactive control word: `12'b001010100011`):

| Group | Signals | Active State | Inactive Default |
| :--- | :--- | :--- | :--- |
| **Register Loads** | `marload`, `irload`, `accload`, `bload`, `oload` | `0` (active-low) | `1` |
| **Bus Enables** | `pcwr`, `ramwr`, `irwr`, `accwr`, `aluwr` | `1` (active-high) | `0` |
| **PC & ALU Control** | `pcinc`, `op` (`0` = ADD, `1` = SUB) | `1` (active-high) | `0` |

## Instruction Set

Each instruction is 8 bits wide: `{opcode[3:0], addr[3:0]}` using direct 4-bit memory addressing (`0x0`–`0xF`).

| Mnemonic | Opcode | Format | Operation |
| :--- | :--- | :--- | :--- |
| `LDA` | `4'b0000` (`0x0`) | `0x` | `A ← RAM[x]` |
| `ADD` | `4'b0001` (`0x1`) | `1x` | `B ← RAM[x]`, then `A ← A + B` |
| `SUB` | `4'b0010` (`0x2`) | `2x` | `B ← RAM[x]`, then `A ← A − B` |
| `OUT` | `4'b1110` (`0xE`) | `E0` | `disp ← A` |
| `HLT` | `4'b1111` (`0xF`) | `F0` | Freezes control FSM in `T4` |

### Machine Cycle Breakdown (`T1`–`T6`)

* **Fetch Cycle (all instructions)**
  * `T1` (`6'b000001`): `pcwr = 1`, `marload = 0` — copy PC to MAR
  * `T2` (`6'b000010`): `pcinc = 1` — increment PC
  * `T3` (`6'b000100`): `ramwr = 1`, `irload = 0` — load `RAM[MAR]` into IR
* **Execute Cycle**
  * `T4` (`6'b001000`): `LDA`/`ADD`/`SUB` send `IR[3:0]` to MAR (`irwr = 1`, `marload = 0`); `OUT` latches `A` into `opreg` (`accwr = 1`, `oload = 0`); `HLT` holds `state <= state`
  * `T5` (`6'b010000`): `LDA` loads `RAM[MAR]` into `A` (`ramwr = 1`, `accload = 0`); `ADD`/`SUB` load `RAM[MAR]` into `B` (`ramwr = 1`, `bload = 0`)
  * `T6` (`6'b100000`): `ADD`/`SUB` enable ALU onto the bus and latch result into `A` (`op = 0/1`, `aluwr = 1`, `accload = 0`)

## Verification

`tb.v` runs a 10 ns clock (100 MHz), loads the expression **`15 + 27 − 12 = 30`** into RAM during reset (`prog = 1`, `wp = 1`), switches to RUN mode, executes 35 clock cycles, and checks that `disp === 8'h1E`.

### Test Program

| Address | Byte | Meaning |
| :--- | :--- | :--- |
| `0x0` | `09` | `LDA 0x9` (load `15`) |
| `0x1` | `1A` | `ADD 0xA` (add `27` → `42` / `0x2A`) |
| `0x2` | `2B` | `SUB 0xB` (subtract `12` → `30` / `0x1E`) |
| `0x3` | `E0` | `OUT` (latch `0x1E` onto `disp`) |
| `0x4` | `F0` | `HLT` (freeze FSM at `T4`) |
| `0x9` | `0F` | Data: `15` |
| `0xA` | `1B` | Data: `27` |
| `0xB` | `0C` | Data: `12` |

### Observed GTKWave Trace

* **`0–80 ns` (PROGRAM mode):** Writes instructions (`09`, `1A`, `2B`, `E0`, `F0`) and operands (`0F`, `1B`, `0C`) into RAM via `progadd` and `progdata`.
* **`~90–305 ns` (RUN mode):** Accumulator steps `0x00 → 0x0F → 0x2A → 0x1E`; `bus[7:0]` shows `z0`–`z4` and `z9`/`zA`/`zB` during `T1`/`T4` because the 4-bit PC and IR drive only `bus[3:0]` while `bus[7:4]` stays high-impedance.
* **`~305 ns` (`OUT`):** `accwr = 1` and `oload = 0` latch `0x1E` (`30`) onto `disp[7:0]`.
* **`HLT`:** FSM locks at `state[5:0] = 08` (`T4`), keeping `disp` steady at `0x1E`.

## How to Run

### 1. Simulate & View Waveforms

Because `tb.v` includes `main.v` and `main.v` includes all 9 submodules via `` `include ``, compile **only** `tb.v` (passing `*.v` causes duplicate module errors):

```bash
iverilog -o cpu.out tb.v
vvp cpu.out
gtkwave cpu.vcd
```

Expected console output:

```text
PASS: disp = 30 (0x1e)
```

### 2. Generate the Block Diagram (Yosys)

Export a module-level SVG schematic directly from `main.v`:

```bash
yosys -p "read_verilog main.v; hierarchy -top main; show -format svg -prefix cpu_blocks main"
```

## Tools Used

* **HDL:** Verilog
* **Simulation:** Icarus Verilog (`iverilog`, `vvp`)
* **Waveform Viewer:** GTKWave
* **Synthesis / Schematic:** Yosys & Graphviz

## Planned Next Steps

* Expand the ISA with `JMP`, `JZ`, `JC`, and `LDI` plus a status flags register
* Build toward a multi-cycle / pipelined processor architecture| :--- | :--- | :--- |
| `LDA` | `4'b0000` (`0x0`) | `0x` | `A ← RAM[x]` |
| `ADD` | `4'b0001` (`0x1`) | `1x` | `B ← RAM[x]`, then `A ← A + B` |
| `SUB` | `4'b0010` (`0x2`) | `2x` | `B ← RAM[x]`, then `A ← A − B` |
|
