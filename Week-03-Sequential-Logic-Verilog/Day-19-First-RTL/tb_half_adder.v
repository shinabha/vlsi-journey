`timescale 1ns/1ps

module tb_half_adder;

// Declare signals
reg a, b;
wire sum, carry;

// Instantiate Half Adder
half_adder uut (
    .a(a),
    .b(b),
    .sum(sum),
    .carry(carry)
);

// Dump waveform
initial begin
    $dumpfile("half_adder.vcd");
    $dumpvars(0, tb_half_adder);
end

// Apply stimulus
initial begin
    $display("=== Half Adder Simulation ===");
    $display("Time\t A\t B\t Sum\t Carry");
    $monitor("%0t\t %b\t %b\t %b\t %b", $time, a, b, sum, carry);

    // Test all 4 input combinations
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;

    $display("=== Simulation Complete ===");
    $finish;
end

endmodule
