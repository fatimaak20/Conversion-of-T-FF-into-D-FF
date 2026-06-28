
`timescale 1ns/1ps

module t_ff_into_d_ff_tb;

reg clk;
reg rst;
reg d;
wire q;

t_to_d dut(
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("t_ff_into_d_ff.vcd");
    $dumpvars(0,t_ff_into_d_ff_tb);

    clk=0;
    rst=1;
    d=0;

    $monitor("Time=%0dns rst=%b d=%b q=%b",$time,rst,d,q);

    #10 rst=0;

    #10 d=1;
    #10 d=0;
    #10 d=1;
    #10 d=1;
    #10 d=0;

    #20 $finish;
end

endmodule