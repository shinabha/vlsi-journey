# Day 19 — Verilog Ports, Multi-bit Signals and First RTL Code

## Date
05 December 2026

## Topics Studied
- Verilog number notation: size'base'value (eg. 4'b1010, 8'hFF)
- Multi-bit signals: wire [7:0], reg [3:0]
- Bit selection: data[7:4], data[0]
- Concatenation: {a, b}
- Verilog operators: bitwise (&,|,~,^), arithmetic (+,-,*), comparison (==,!=)
- Reduction operators: &a, |a, ^a
- First RTL files written: and_gate.v, half_adder.v, full_adder.v, xnor_gate.v

## Key Rules

### Number Notation
- 4'b1101 = 4-bit binary 1101 = 13 in decimal
- 8'hFF   = 8-bit hex FF = 255
- 4'd9    = 4-bit decimal 9

### wire vs reg
- output wire [7:0] result → 8-bit output wire declaration
- assign → wire
- always → reg

### Critical Operator Distinction
- + is arithmetic addition (NOT OR)
- | is bitwise OR
- assign sum = a + b → adder circuit
- assign y = a | b   → OR gate

## RTL Files Created
- and_gate.v: assign y = a & b
- half_adder.v: assign sum = a^b, assign carry = a&b
- full_adder.v: assign sum = a^b^cin, assign cout = (a&b)|(b&cin)|(a&cin)
- xnor_gate.v: assign y = ~(a^b)

## Quiz Results

| Question | Answer | Result |
|----------|--------|--------|
| Q1. 4'b1101 in decimal? | 13 | ✅ |
| Q2. Declare 8-bit output wire result? | Explained in words, no Verilog written | ❌ |
| Q3. Extract bits 7:4 from data? | assign upper = data[7:4] | ✅ |
| Q4. XNOR gate module? | Wrong name + used + instead of \| (corrected after) | ❌ |
| Q5. Mystery module = ? | Said OR gate, correct = 4-bit adder | ❌ |

Score: 2.5 / 5

## Mistakes to Fix
1. Always write Verilog code when asked for a declaration
2. + is arithmetic addition, | is bitwise OR — never confuse these
3. XNOR = ~(a^b), not (a&b)+(~a&~b)
4. assign sum = a+b is an adder, not an OR gate

## VLSI Connection
- Every RTL file is a Verilog module
- Multi-bit signals represent data buses in chip design
- Bit selection used in datapath design constantly
- Correct operator choice directly affects what hardware is synthesized

## Next Session
Day 20 — First Simulation with Icarus Verilog and GTKWave
