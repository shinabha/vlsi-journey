# Day 15 — Combinational vs Sequential Logic and SR Latch

## Date
01 December 2026

## Topics Studied
- Combinational logic: output depends only on current inputs, no memory
- Sequential logic: output depends on current inputs AND past history, has memory
- Latch: simplest sequential element, level sensitive, stores one bit
- SR Latch: Set-Reset latch built from NOR or NAND gates

## Key Differences

| Feature | Combinational | Sequential |
|---------|--------------|------------|
| Memory | No | Yes |
| Clock | Not needed | Usually needed |
| Output depends on | Current inputs only | Current inputs + past state |
| Example | AND gate, Adder, MUX | Latch, Flip-flop, Counter |

## SR NOR Latch Truth Table

| S | R | Q | Action |
|---|---|---|--------|
| 0 | 0 | Hold | Remember previous state |
| 0 | 1 | 0 | Reset |
| 1 | 0 | 1 | Set |
| 1 | 1 | Invalid | Forbidden state |

## SR NAND Latch Truth Table

| S' | R' | Q | Action |
|----|-----|---|--------|
| 1 | 1 | Hold | Remember |
| 1 | 0 | 0 | Reset |
| 0 | 1 | 1 | Set |
| 0 | 0 | Invalid | Forbidden |

## Key Points
- S=R=1 forbidden in NOR latch: forces Q=Q'=0, violates complement rule
- S'=R'=0 forbidden in NAND latch: same reason
- Latch is level sensitive (not edge triggered like flip-flop)
- Accidental latch inference in Verilog is a common beginner mistake

## Quiz Results

| Question | Answer | Result |
|----------|--------|--------|
| Q1. Combinational vs sequential, examples? | No memory vs memory, AND gate vs Counter | ✅ |
| Q2. SR NOR latch S=1,R=0 → Q? | Q=1, Q'=0 | ✅ |
| Q3. SR latch S=0,R=0 → output? | Q holds previous value | ✅ |
| Q4. Why S=1,R=1 forbidden? | Q and Q' both forced to 0, invalid | ✅ |
| Q5. SR NAND latch S'=0,R'=1 → Q? | Q=1 (active LOW set) | ✅ |

Score: 5 / 5

## VLSI Connection
- SR latch is building block of D flip-flop
- D flip-flop is used in every sequential Verilog design
- Latch inference in Verilog occurs with incomplete if-else in always blocks

## Next Session
Day 16 — Flip-Flops: D, JK and T types
