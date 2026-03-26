# MIPS Assembly & Digital Logic Circuits

Assignments for a computer systems course covering MIPS assembly programming and digital circuit design using [Logisim-evolution](https://github.com/reds-heig/logisim-evolution).

---

## Repository Structure

```
.
├── mini2.asm       # String rotation with shift amount
├── mini3.asm       # Recursive factorial
├── mini4/
│   └── mimi4.asm   # Name formatter with memory-mapped I/O
├── a5.circ         # Logisim circuit – Assignment 5
├── a6.circ         # Logisim circuit – Assignment 6
└── project.circ    # Logisim circuit – Final project
```

---

## MIPS Assembly

### `mini2.asm` — String Rotation
Prompts the user for a string (up to 30 characters) and a positive integer `n`, then prints the string rotated left by `n` positions.
- Input validation: rejects empty strings and non-positive integers
- Custom `string_to_int` (atoi) implementation
- Output formatted as `[shifted string]`

### `mini3.asm` — Recursive Factorial
Reads a non-negative integer and computes its factorial using a recursive function call with proper stack frame management.
- Input validation: rejects negative values
- Loop to ask again after each computation (Y/N prompt)
- Demonstrates `jal`/`jr $ra` calling convention and `$sp` management

### `mini4/mimi4.asm` — Name Formatter with Memory-Mapped I/O
Reads a first and last name from the keyboard using raw memory-mapped I/O (no syscalls), then prints in `Last, F.` format.
- Implements `PUTCHAR` and `GETCHAR` by polling the receiver/transmitter control registers at `0xffff0000`
- Custom `puts` (print string) and `gets` (read string) built on top of the char primitives
- Demonstrates low-level hardware interaction without OS support

---

## Digital Logic Circuits (Logisim-evolution)

### `a5.circ` — Assignment 5
Digital circuit built in Logisim-evolution. Uses combinational and sequential logic components including gates, multiplexers, and memory elements.

### `a6.circ` — Assignment 6
Extended circuit design building on assignment 5 concepts, involving more complex datapath or control logic.

### `project.circ` — Final Project
Capstone circuit design integrating the course's digital logic topics.

---

## Tools

- **MIPS**: Run `.asm` files in [MARS](http://courses.missouristate.edu/KenVollmar/MARS/) or [SPIM](http://spimsimulator.sourceforge.net/)
- **Circuits**: Open `.circ` files with [Logisim-evolution](https://github.com/reds-heig/logisim-evolution)
