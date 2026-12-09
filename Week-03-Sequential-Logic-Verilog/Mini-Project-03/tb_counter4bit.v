`timescale 1ns/1ps
module tb_counter4bit;
reg clk,rst;
wire [3:0]count;
counter4bit uut(
    .clk(clk),
    .rst(rst),
    .count(count)
);
initial clk = 0;
always #5 clk = ~clk;

       
initial begin
$dumpfile("counter4bit.vcd");
$dumpvars(0,tb_counter4bit);
end
initial begin
$display("=== 4 BIT COUNTER SIMULATION ===");
$display("Time\t clk\t rst\t count");
$monitor("%0t\t %b\t %b\t %b",$time,clk,rst,count);
rst = 1;  #20;
 rst = 0;#200;
$display("=== SIMULATION COMPLETE ===");
$finish;
end
endmodule

