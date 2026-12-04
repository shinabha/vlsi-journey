# Day 18 — Setup Time, Hold Time, HDL Introduction and Verilog Basics

## Date
04 December 2026

## Topics Studied
- Setup time: D must be stable minimum time BEFORE clock edge
- Hold time: D must be stable minimum time AFTER clock edge
- Violation → metastable state → undefined output → system failure
- HDL: Hardware Description Language — describes hardware not algorithm
- Verilog: most used HDL, concurrent execution unlike C
- Module structure: inputs, outputs, internal logic
- wire: used with assign, represents physical connection
- reg: used in always blocks, holds value in simulation
- assign: continuous assignment, permanently active hardware connection

## Key Concepts

### Setup and Hold Time
- Setup time (Tsu): D stable BEFORE clock edge
- Hold time (Th): D stable AFTER clock edge
- Violation → metastability → chip failure

### Verilog vs C
| Feature | C | Verilog |
|---------|---|---------|
| Execution | Sequential | Concurrent |
| Describes | Algorithm | Hardware |
| Time | No concept | Clock cycles |

### wire vs reg Rule
- assign statement → use wire
- always block → use reg

## Module Template
```verilog
module module_name (
    input  wire a,
    input  wire b,
    output wire y
);
// logic here
endmodule
```

## Quiz Results

| Question | Answer | Result |
|----------|--------|--------|
| Q1. Setup time and violation? | Correct, all 4 consequences stated | ✅ |
| Q2. Verilog vs C execution? | C sequential, Verilog concurrent | ✅ |
| Q3. NAND gate Verilog module? | Correct module written | ✅ |
| Q4. wire vs reg usage? | wire=assign, reg=always | ✅ |
| Q5. assign y = (a&b)\|(~c) meaning? | Permanently connected AND-OR-NOT | ✅ |

Score: 5 / 5

## VLSI Connection
- Setup/hold time violations detected by Static Timing Analysis tools
- Every RTL design file is a Verilog module
- assign and always are the two workhorses of Verilog RTL coding

## Next Session
Day 19 — Verilog Ports, wire, reg, Multi-bit signals and First RTL Code
