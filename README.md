# ALU in Verilog

An arithmetic logic unit built up in three steps, from single gates to a complete 4-bit ALU and a version of any width. Written in Verilog and simulated with Icarus Verilog and GTKWave.

Group project for CS 3339 Computer Architecture at Texas State University, July 2025. Group members: Shelby Jenkins, Ryan Kerlick and Mason Meinscher.

## The three steps

| Folder | What was built | Report |
| --- | --- | --- |
| `step1-gates` | Single-bit NAND, NOR and NOT gates and a shifter, each with a testbench | 18 pages |
| `step2-4bit-modules` | 4-bit and N-bit versions of AND, NAND, OR, NOR, XOR, XNOR and NOT, a shifter, a full adder, an adder, a subtractor, a multiplier and a divider | 67 pages |
| `final-alu` | The ALU itself: every module from step 2 behind one control input | 27 pages |

Each folder holds:

- `verilog/` the modules and their testbenches (`*_tb.v`)
- `Report.pdf` the write-up for that step, with truth tables, the code and the waveforms
- `report/` the LaTeX source and figures for the report

## The ALU

`final-alu/verilog/alu.v` takes two 4-bit inputs `a` and `b`, a carry or borrow in `c`, and a 4-bit control code. It produces two 4-bit outputs, `x` and `y`, and an `invalid` flag.

| Control | Operation | Output |
| --- | --- | --- |
| 0 | AND | `y` |
| 1 | NAND | `y` |
| 2 | OR | `y` |
| 3 | NOR | `y` |
| 4 | XOR | `y` |
| 5 | XNOR | `y` |
| 6 | NOT | `x` is not-a, `y` is not-b |
| 7 | Shift `a` | left and right shifts in `x` and `y` |
| 8 | Add with carry in | sum in `y`, carry out in `x` |
| 9 | Subtract with borrow in | difference in `y`, borrow out in `x` |
| A | Multiply | high half of the product in `x`, low half in `y` |
| B | Divide | quotient in `x`, remainder in `y` |
| C to F | Not defined | both outputs 0, `invalid` set |

`aluNbit.v` is the same design with the width as a parameter.

## Testing

The 4-bit testbench drives the ALU with every possible input: two 4-bit values, the carry in and the control code, 8,192 combinations in all. For wider versions, where that is no longer practical, the testbench uses at least 10,000 random inputs per width.

## Running it

You need [Icarus Verilog](https://steveicarus.github.io/iverilog/) and, to look at waveforms, [GTKWave](https://gtkwave.sourceforge.net/).

The ALU uses the modules from step 2, so compile them together. For example, the 16-bit ALU with 20,000 random tests:

```bash
cd step2-4bit-modules/verilog
iverilog -o aluNbit.vvp ../../final-alu/verilog/aluNbit.v ../../final-alu/verilog/aluNbit_tb.v \
  andNbit.v adderNbit.v dividerNbit.v multiplierNbit.v nandNbit.v norNbit.v notNbit.v orNbit.v \
  subtractNbit.v xnorNbit.v xorNbit.v fulladder.v \
  -P aluNbit_tb.WIDTH=16 -P aluNbit_tb.RVECTORS=20000
vvp aluNbit.vvp
```

The exact command the group used is in `final-alu/verilog/aluNbit.txt`.

## Notes

The report PDFs were rebuilt from the LaTeX sources in `report/`. The report layout is based on a public template; its author's note is in `report/TEMPLATE-CREDIT.txt`.
