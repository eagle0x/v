`timescale 1ns/1ps
module mul_4bit_tb;
reg [3:0]a,b;
wire [7:0] mul;
mul_4bit dut(.a(a),.b(b),.mul(mul));

initial begin
    $dumpfile("build/mul_4bit.vcd");
    $dumpvars(0,mul_4bit_tb);
    a=4'b1111;b=4'b1111;#10;
    a=4'b1111;b=4'b0010;#10;
    $finish;
end
endmodule