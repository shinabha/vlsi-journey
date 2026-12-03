# Day 17 — Registers, Counters, Clock and Reset

## Date
03 December 2026

## Topics Studied
- Register: group of D flip-flops storing multiple bits
- Shift register: data shifts one position per clock edge
- Binary counter: counts through binary sequence on each clock edge
- Clock: heartbeat of synchronous circuits, period T = 1/f
- Reset: initializes flip-flops to known state

## Key Concepts

### Register
- N flip-flops → N-bit register
- All share same clock and reset
- All capture inputs simultaneously at clock edge

### 4-bit Counter Sequence
- Counts 0000 to 1111 then wraps to 0000
- Each bit toggles at half the frequency of the previous bit

### Right Shift Rule
- Serial_In enters at MSB (Q3 side)
- Data moves right toward Q0
- Q0 is discarded each cycle

### Reset Types
| Type | Trigger | Preferred |
|------|---------|-----------|
| Synchronous | Clock edge only | ✅ Modern RTL |
| Asynchronous | Immediately | Power-on init |

## Verilog Preview
```verilog
// 4-bit register with synchronous reset
always @(posedge clk)
    if (rst)
        q <= 4'b0000;
    else
        q <= d;

// 4-bit counter
always @(posedge clk)
    if (rst)
        count <= 4'b0000;
    else
        count <= count + 1;
```

## Quiz Results

| Question | Answer | Result |
|----------|--------|--------|
| Q1. 8-bit register needs how many FFs? | 8 | ✅ |
| Q2. Counter after 6 edges from 0? | 0110 = 6 | ✅ |
| Q3. Sync vs async reset, preferred? | Sync preferred, correct explanation | ✅ |
| Q4. Right shift Q=1010, Serial_In=1? | Said 0101, correct = 1101 | ❌ |
| Q5. Counter at 14, next 3 states? | 15, 0, 1 | ✅ |

Score: 4 / 5

## Mistake to Fix
- Right shift: Serial_In enters at MSB (Q3), data moves right, Q0 lost
- Left shift: Serial_In enters at LSB (Q0), data moves left, Q3 lost

## VLSI Connection
- Registers store operands and results in ALU datapath
- Counters used for address generation, timing, state sequencing
- Clock period determines maximum operating frequency of chip
- Reset ensures chip starts in known state after power-on

## Next Session
Day 18 — Setup Time, Hold Time, HDL Introduction and Verilog Basics
