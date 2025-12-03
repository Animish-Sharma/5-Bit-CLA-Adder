`timescale 1ns/1ps

module d_ff #(parameter WIDTH=5)(
    input clk,
    input [WIDTH-1:0] d,
    output reg [WIDTH-1:0] q
);
    always @(posedge clk)
        q <= d;
endmodule

module pg_gen(
    input [4:0] a,
    input [4:0] b,
    output [4:0] p,
    output [4:0] g
);
    assign p = a ^ b;
    assign g = a & b;
endmodule

module cla_unit(
    input cin,
    input [4:0] p,
    input [4:0] g,
    output [4:0] c
);
    assign c[0] = g[0] | (p[0] & cin);
    assign c[1] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
    assign c[2] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin);
    assign c[3] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & cin);
    assign c[4] = g[4] | (p[4] & c[3]);
endmodule

module sum_gen(
    input [4:0] p,
    input [4:0] c_prev,
    output [4:0] sum
);
    assign sum = p ^ c_prev;
endmodule

module cla_5bit(
    input [4:0] a,
    input [4:0] b,
    input cin,
    output [4:0] sum,
    output cout
);
    wire [4:0] p, g, c;

    pg_gen pg(a, b, p, g);
    cla_unit cu(cin, p, g, c);
    sum_gen sg(p, {c[3:0], cin}, sum);

    assign cout = c[4];
endmodule

module top(
    input clk,
    input [4:0] a_in,
    input [4:0] b_in,
    output [4:0] sum_out,
    output cout_out
);
    wire [4:0] a_r, b_r, s_w;
    wire c_w;

    d_ff #(5) da(clk, a_in, a_r);
    d_ff #(5) db(clk, b_in, b_r);

    cla_5bit cla(a_r, b_r, 1'b0, s_w, c_w);

    d_ff #(5) ds(clk, s_w, sum_out);
    d_ff #(1) dc(clk, c_w, cout_out);
endmodule
