
`timescale 1ns/1ps

module t_ff_into_d_ff(
    input clk,
    input rst,
    input d,
    output reg q
);

wire t;
assign t = d ^ q;

always @(posedge clk) begin
    if(rst)
        q <= 0;
    else if(t)
        q <= ~q;
    else
        q <= q;
end

endmodule