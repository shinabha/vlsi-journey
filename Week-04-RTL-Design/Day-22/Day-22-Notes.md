# Day 22: Verilog Operators and Continuous Assignments

## Date
10 December 2026

## Topics Studied
- Bitwise operators: & | ^ ~ (same width result)
- Arithmetic: + - *
- Logical: && || ! (1-bit result)
- Comparison: == != > < >= <=
- Reduction: &a |a ^a (one operand, 1-bit result)
- Shift, conditional, concatenation, replication
- Continuous assignment: assign statements run in parallel

## Practical
- logic_demo.v with tb_logic_demo.v, simulated in Icarus Verilog
- Tested a=1010,b=0110 and a=1001,b=1001
- sum_out is 5 bits so the carry is kept (10 + 6 = 10000)
- Screenshots in screenshots/

## Quiz
Score: 3.5 / 5
- Q1: first attempt used a for both operands in (a)-(c); corrected after review, all four right
- Q2, Q3: correct
- Q4: meanings written, results missing
- Q5: compare4 logic right, but a and b were declared 1 bit instead of [3:0]

## Mistakes to Fix
1. Write both operands one under the other before doing bitwise operations
2. Multi-bit ports need [3:0] in the declaration
3. $display is lowercase; $monitor argument order must match the header
4. Save the file (Ctrl+S) before compiling
