# Bespoke Processor Test Vector Generator

This project generates test vectors for Bespoke Processor (BP) generation. These vectors are used to cover all relevant behaviour for a target application.

## Structure

- `testsuite/` — C source code of the test applications. We use Quark/Rivet to compile these. Any compiler can be used instead, but Quark handles picolibc building/linking and lets you customise the I/O function definitions, which is ideal for embedded environments.
- `InputData/` — Pre-compiled target applications (per architecture), used as input to the pipeline.
- `gen_data/` — Driver script (`gen_data.py`) that runs the full processing pipeline over the test applications and writes generated test vectors to `gen_data/output/`.
- `src/` — Pipeline source code (syntax generation, semantic generation, disassembler, assembler, architecture definitions).

We also use Quark/Rivet as our ISA simulator, which returns run-time data for the paths taken. Any ISA simulator can be swapped in, but you may need to reformat its output so this project can correctly process it.

## Setup

Requires Python 3. Set up a virtual environment and install the dependencies:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Activate the venv (`source .venv/bin/activate`) in every new shell before running the pipeline.

## How to run

`gen_data.py` handles processing multiple input files into test vectors:

```bash
python3 gen_data.py <ARCH> <TEST_DIR/VER> <ISA_SIM>
```

Example:

```bash
python3 gen_data.py riscvi riscvi rv32db
```

- `ARCH` — target architecture (e.g. `riscvi`, `riscvim`, `msp430`).
- `TEST_DIR/VER` — name of the subdirectory under `InputData/` to process (e.g. `riscvi`, `riscvim`, `msp430`).
- `ISA_SIM` — ISA simulator to use (e.g. `rv32db`, `msp430db`). Optional — defaults to `rv32db` if omitted.

This requires that pre-compiled target applications already exist under `InputData/<TEST_DIR/VER>/`, one subdirectory per test.

Output is written to `gen_data/output/`, and per-test logs/timing reports are written to `logs/`.
