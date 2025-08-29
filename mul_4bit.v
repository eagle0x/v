`include "b2s.v"
`include "adder_3bit.v"
module mul_4bit (
    input [3:0] a,b,
    output [7:0] mul
);
    wire w00=a[0]&b[0];
    
    wire w10=a[1]&b[0];
    wire w01=a[0]&b[1];
    
    wire w20=a[2]&b[0];
    wire w11=a[1]&b[1];
    wire w02=a[0]&b[2];
    
    wire w30=a[3]&b[0];
    wire w21=a[2]&b[1];
    wire w12=a[1]&b[2];
    wire w03=a[0]&b[3];
    
    wire w31=a[3]&b[1];
    wire w22=a[2]&b[2];
    wire w13=a[1]&b[3];
    
    wire w32=a[3]&b[2];
    wire w23=a[2]&b[3];

    wire w33=a[3]&b[3];
    
    assign mul[0]=a[0]&b[0];
    
    wire [2:0]c0;
    b2s b0({2'b00,w10,w01},c0);//010
    assign mul[1]=c0[0];

    wire [2:0]c1;
    b2s b1({c0[1],w20,w11,w02},c1);//100
    assign mul[2]=c1[0];

    wire [2:0]c2;
    wire [3:0]s0;
    b2s b2({w30,w21,w12,w03},c2);
    adder_3bit a0({1'b0,c1[2:1]},c2,s0);//110
    assign mul[3]=s0[0];

    wire [2:0]c3;
    wire [3:0]s1;
    b2s b3({1'b0,w31,w22,w13},c3);
    adder_3bit a1(s0[3:1],c3,s1);//110
    assign mul[4]=s1[0];

    wire [3:0]s2;
    wire [2:0]c4=w32+w32;//
    adder_3bit a2(s1[3:1],c4,s2);//101
    assign mul[5]=s2[0];

    wire [1:0] c5;
    adder_3bit a3(s2[3:1],{2'b0,w33},{c5,mul[7:6]});//11
endmodule