`timescale 1ns/1ps
module tb_logic_demo;
reg [3:0]a,b;
wire [3:0]and_out, or_out;
wire [4:0] sum_out;
wire equal,parity_a;
logic_demo uut (
    .a(a),
    .b(b),
    .and_out(and_out),
    .or_out(or_out),
    .equal(equal),
    .sum_out(sum_out),
    .parity_a(parity_a)
);
initial begin
$dumpfile("logic_demo.vcd");
$dumpvars(0,tb_logic_demo);
end
initial begin
$display("=== LOGIC DEMO ===");
$display("Time\t a\t b\t and_out\t or_out\t equal\t parity_a\t sum_out");
$monitor("%0t\t %b\t %b\t %b\t %b\t %b\t %b\t %b",
  $time, a, b, and_out, or_out, equal, parity_a, sum_out);
a=4'b1010; b=4'b0110; #10;
a=4'd9; b=4'd9; #10;
$display("=== SIMULATION COMPLETE ===");
$finish;
end 
endmodule