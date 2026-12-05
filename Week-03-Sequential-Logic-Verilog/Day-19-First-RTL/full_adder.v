// Full Adder — Day 19
// Adds three 1-bit numbers (A, B, Carry-in)
// Inputs: a, b, cin
// Outputs: sum, cout

module full_adder (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);

assign sum  = a ^ b ^ cin;
assign cout = (a & b) | (b & cin) | (a & cin);

endmodule
