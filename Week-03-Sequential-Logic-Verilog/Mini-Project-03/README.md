# Week 3 Mini Project: 2:1 MUX and 4-bit Counter (Verilog)

## Date
09 December 2026

## Status
Completed and simulated. Tools: Icarus Verilog, GTKWave.

## Files
- mux2to1.v, tb_mux2to1.v
- counter4bit.v, tb_counter4bit.v
- screenshots/ (terminal output and waveforms)

## Project 1: 2:1 MUX
- Inputs: d0, d1, sel. Output: y.
- assign y = sel ? d1 : d0;
- Testbench checks all four sel/d0/d1 combinations by reading the printed output against the expected table.
- Result: all four cases match the expected output.

## Project 2: 4-bit Counter
- Inputs: clk, rst (synchronous, active high). Output: count[3:0].
- Counts 0 to 15 and wraps to 0 through 4-bit overflow.
- Testbench: 10 ns clock, reset for 20 ns, then about 20 cycles of counting.
- Result: waveform shows reset, count up to F, wrap to 0, and continued counting.

## Verification Method
- Outputs were checked by reading the terminal output and waveform.
- The testbenches have no automatic pass/fail checking. Self-checking testbenches come in Week 6.

## Mistakes Made and Fixed During This Project
- Typed d-o instead of d-zero in the testbench (do is a Verilog keyword)
- Trailing comma after the last port connection
- Output declaration order (needs: direction, type, width, name)
- Missing clock generation in the first counter testbench

## Concept Notes
- count is reg inside the counter (assigned in an always block) and wire in the testbench (driven by the module output port).
- The 15 to 0 wrap comes from count <= count + 1 on a 4-bit register: 16 does not fit in 4 bits, so the top bit is dropped.
