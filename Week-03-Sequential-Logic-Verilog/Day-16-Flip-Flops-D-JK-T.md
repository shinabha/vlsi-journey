# Day 16 — Flip-Flops: D, JK and T Types

## Date
02 December 2026

## Topics Studied
- Flip-flop vs latch: edge triggered vs level triggered
- D flip-flop: captures D at rising clock edge, most used in VLSI
- JK flip-flop: J=K=1 toggles output, no forbidden state
- T flip-flop: T=1 toggles, T=0 holds, used in counters

## Key Concepts

### Clock Edge
- Rising edge: 0→1 transition
- Falling edge: 1→0 transition
- Positive edge triggered: posedge clk in Verilog

### D Flip-Flop
- Q captures D at every rising clock edge
- Between edges Q holds its value
- Verilog: always @(posedge clk) q <= d;

### JK Flip-Flop Truth Table
| J | K | Q next | Action |
|---|---|--------|--------|
| 0 | 0 | Q | Hold |
| 0 | 1 | 0 | Reset |
| 1 | 0 | 1 | Set |
| 1 | 1 | Q' | Toggle |

### T Flip-Flop
- T=0 → hold
- T=1 → toggle (Q becomes opposite)
- Q(next) = T ⊕ Q

## Verilog: D Flip-Flop with Synchronous Reset
```verilog
always @(posedge clk)
    if (rst)
        q <= 0;
    else
        q <= d;
```

## Quiz Results

| Question | Answer | Result |
|----------|--------|--------|
| Q1. Latch vs flip-flop difference? | Level vs edge triggered | ✅ |
| Q2. D FF, D=1 at rising edge → Q? | Q=1 | ✅ |
| Q3. JK FF, J=K=1, Q=0 → Q next? | Said Q=0, correct=Q=1 (toggle error) | ❌ |
| Q4. T FF, T=1, Q=1 → Q next? | Q=0 | ✅ |
| Q5. Verilog D FF synchronous reset? | Correct code written | ✅ |

Score: 4 / 5

## Mistake to Fix
- Toggle ALWAYS means flip to opposite
- Q=0 + toggle = Q becomes 1
- Q=1 + toggle = Q becomes 0

## VLSI Connection
- D flip-flop is used for every register in RTL design
- always @(posedge clk) is the most written line in Verilog
- T flip-flop chain builds binary counters (clock dividers)
- JK rarely used directly in modern RTL — synthesized from D flip-flops

## Next Session
Day 17 — Registers, Counters, Clock and Reset
