# Day 13 — Combinational Circuits: Half Adder, Full Adder, MUX, Decoder

## Date
29 November 2026

## Topics Studied
- Combinational circuits: output depends only on current inputs, no memory
- Half Adder: adds 2 bits, produces Sum and Carry
- Full Adder: adds 3 bits (A, B, Cin), produces Sum and Cout
- 2:1 MUX: selects one of 2 inputs based on select signal
- 4:1 MUX: selects one of 4 inputs based on 2 select signals
- 2:4 Decoder: 2 inputs, 4 output lines, exactly one HIGH at a time

## Boolean Expressions

### Half Adder
- Sum = A ⊕ B
- Carry = A · B

### Full Adder
- Sum = A ⊕ B ⊕ Cin
- Cout = (A·B) + (B·Cin) + (A·Cin)

### 2:1 MUX
- Y = S'·D0 + S·D1

### 2:4 Decoder
- Y0 = A'·B', Y1 = A'·B, Y2 = A·B', Y3 = A·B

## Ripple Carry Adder
- Chain of Full Adders
- Cout of each stage → Cin of next stage
- 4-bit adder needs 4 Full Adders
- First stage Cin = 0

## Verilog Preview
- assign S = A ^ B;      // Half Adder Sum
- assign C = A & B;      // Half Adder Carry
- assign Y = S ? D1 : D0; // 2:1 MUX

## Quiz Results

| Question | Answer | Result |
|----------|--------|--------|
| Q1. Half Adder A=1,B=1 | Sum=0, Carry=1 | ✅ |
| Q2. Full Adder A=1,B=1,Cin=1 | Sum=1, Cout=1 (forgot to state Cout) | ½ |
| Q3. Half Adder expressions | Sum=A⊕B, Carry=A·B, gate diagram drawn | ✅ |
| Q4. MUX D0=0,D1=1,S=1 | Y=D1=1 | ✅ |
| Q5. Decoder A=1,B=0 | Y2 HIGH | ✅ |
| Q6. 4-bit ripple carry adder | 4 Full Adders, carry propagation explained | ✅ |

Score: 5.5 / 6

## Mistake to Fix
- Always state ALL outputs when question asks for multiple values
- Q2 asked Sum AND Cout — always give both

## VLSI Connection
- Half Adder and Full Adder are core of ALU datapath
- MUX implements if-else in hardware
- Decoder used in memory address decoding and register file access

## Next Session
Day 14 — Week 2 Mini Project: 4-bit Binary Adder
