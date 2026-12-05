// AND Gate — Day 19
// Inputs: a, b
// Output: y = a AND b

module and_gate (
    input  wire a,
    input  wire b,
    output wire y
);

assign y = a & b;

endmodule
