`timescale 1ns/1ps

module tb_top;
    reg clk;
    reg [4:0] a;
    reg [4:0] b;

    wire [4:0] sum;
    wire cout;

    top uut(
        .clk(clk),
        .a_in(a),
        .b_in(b),
        .sum_out(sum),
        .cout_out(cout)
    );

    initial begin
        clk = 0;
        a = 0;
        b = 0;
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_top);

        #10 a = 10;  b = 2;
        #10 a = 4;  b = 14;
        #10 a = 2; b = 20;
        #10 a = 11; b = 21;
        #10 a = 1;  b = 2;
        #50 $finish;
    end

    always #5 clk = ~clk;
endmodule
