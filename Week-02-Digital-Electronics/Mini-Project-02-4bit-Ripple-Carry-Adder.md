# Week 2 Mini Project — 4-bit Ripple Carry Adder

## Date
30 November 2026

## Project Title
4-bit Binary Ripple Carry Adder

## Objective
Design a complete 4-bit ripple carry adder using Full Adder stages connected in series.

## Specifications
- Inputs: A3A2A1A0 and B3B2B1B0 (two 4-bit numbers)
- Outputs: S3S2S1S0 (4-bit sum) and Cout (overflow carry)
- FA0 Cin = 0
- Each stage Cout feeds next stage Cin

## Boolean Expressions

### Full Adder (each stage)
- Sum = A ⊕ B ⊕ Cin
- Cout = (A·B) + (B·Cin) + (A·Cin)

## Worked Example: 1011 + 0110

| Stage | A | B | Cin | Sum | Cout |
|-------|---|---|-----|-----|------|
| FA0 | 1 | 0 | 0 | 1 | 0 |
| FA1 | 1 | 1 | 0 | 0 | 1 |
| FA2 | 0 | 1 | 1 | 0 | 1 |
| FA3 | 1 | 0 | 1 | 0 | 1 |

Result: S = 0001, Cout = 1
Binary: 10001 = 17 in decimal
Verification: 11 + 6 = 17 ✅

## Overflow Analysis
- Maximum 4-bit sum: 15 (0 to 2⁴-1)
- Overflow: sum exceeds 15, Cout = 1 signals overflow
- Example: 12 + 6 = 18 → 10010 in binary → 5-bit result → overflow in 4-bit adder

## Real World Applications
- ALU in processors: every arithmetic operation uses binary adders
- Memory address calculation: base address + offset computed using adders

## Project Score
5.5 / 6 — Completed independently without hints.
Missing: real world applications section.
