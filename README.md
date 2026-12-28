# ATMega328P-Disassembler

A simple disassembler for the AVR instruction set of the ATMega328P, written in C++.

## What it does

- Reads Intel HEX (`.hex`) files generated for the ATMega328P
- Maps the memory partitions: vectors, application, bootloader and data
- Identifies 16-bit and 32-bit opcodes
- Translates each instruction into readable AVR assembly
- Includes a set of internal tests to validate the masks, the decoding and the partition map

## Why this project

This project is useful for:
- Learning the structure of AVR opcodes
- Validating the decoding of ATMega328P instructions
- Studying how a simple disassembler works in C++

## Repository structure

- `src/`
  - `main.cpp` — command line and main flow of reading, testing and disassembling
  - `readhex.cpp` — Intel HEX file parser
- `headers/`
  - `instructions.h` — implements the `E_*` decoding and the instruction lookup
  - `init.h` — registers the instruction masks, checkers and handlers
  - `opcode.h` — AVR opcode mask and macro definitions
  - `partition.h` — map of the partitions and of where each instruction starts
  - `test.h` — unit tests for instructions and partitions
- `test_file/` — HEX examples generated from Arduino sketches (`empty`, `blink`, `arithmetic`, `button`, `interrupts`, `progmem_table`, `struct_stack`, `serial` and `all_instructions`)
- `docs/` — reference documents used during development
- `ATMega328P-Disassembler.cbp` — optional Code::Blocks project

## How to build

The most direct way is with `g++`:

```bash
g++ -I headers src/main.cpp src/readhex.cpp -o disassembler
```

> Note: the project also includes a Code::Blocks configuration file if you prefer to use that IDE.

## How to run

Just pass the HEX file:

```bash
./disassembler test_file/blink/build/blink.hex
```

Other options:

```bash
./disassembler --partitions file.hex   # shows only the partition map
./disassembler --linear file.hex       # ignores the map and decodes in sequence
./disassembler --dump file.hex         # also shows the words read
./disassembler --test                  # runs the internal tests
```

## Implemented features

- Support for `16-bit` and `32-bit` AVR instructions
- `E_*` handler for each ATMega328P instruction
- Text output in assembly format, with the target address of branches
- Automated tests (`--test`) that show `PASSED` for each item checked

## Technical notes

- HEX parsing is done in `headers/readhex.h` / `src/readhex.cpp`, record by record, with checksum and address verification
- The HEX file does not say what is code or data: `headers/partition.h` follows the program flow from the vectors and the bootloader to find where each instruction starts. Code called only through a pointer (`ICALL` / `IJMP`) may be shown as not reached
- Decoding uses `std::bitset` to manipulate the opcode bits
- The handlers build the assembly string in `inst::mnemonic_assembly`
- The instruction lookup logic is in `headers/instructions.h`

## License

Licensed under the GNU GPL v3.

## References

- ATMega328P Datasheet
- AVR Instruction Set Manual
- Intel HEX format
