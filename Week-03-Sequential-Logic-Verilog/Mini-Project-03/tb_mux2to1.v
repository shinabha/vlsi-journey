`timescale 1ns/1ps
module tb_mux2to1;
reg d0,d1,sel;
wire y;
mux2to1 uut(
    .d0(d0),
    .d1(d1),
    .sel(sel),
    .y(y)
);
initial begin
$dumpfile("mux2to1.vcd");
$dumpvars(0,tb_mux2to1);
end
initial begin
$display("=== MUX 2 TO 1 SIMULATION ===");
$display("Time\t d0\t d1\t sel\t y");
$monitor("%0t\t %b\t %b\t %b\t %b", $time,d0,d1,sel,y);
sel=0; d0=0; d1=1; #10;
sel=0; d0=1; d1=0; #10;
sel=1; d0=0; d1=1; #10;
sel=1; d0=1; d1=0; #10;
$display("=== SIMULATION COMPLETE ===");
$finish;
end
endmodule
