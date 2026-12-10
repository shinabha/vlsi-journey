module logic_demo (
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire [3:0] and_out,
    output wire [3:0] or_out,
    output wire [4:0] sum_out,
    output wire       equal,
    output wire       parity_a
);

assign and_out  = a & b;
assign or_out   = a | b;
assign sum_out  = a + b;
assign equal    = (a == b);
assign parity_a = ^a;

endmodule