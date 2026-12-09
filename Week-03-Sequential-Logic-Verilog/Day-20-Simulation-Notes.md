# Day 20: First Simulation with Icarus Verilog and GTKWave

## Date
06 December 2026

## What Was Done
- Wrote a testbench for the Half Adder (Day-19-First-RTL/tb_half_adder.v)
- Compiled with iverilog, ran with vvp, viewed waveform in GTKWave
- Screenshots: Day-19-First-RTL/screenshots/

## Commands Used
iverilog -o half_adder_sim half_adder.v tb_half_adder.v
vvp half_adder_sim
gtkwave half_adder.vcd

## Result
All four input combinations (00, 01, 10, 11) gave the expected Sum and Carry.
The waveform matched the Half Adder truth table.
