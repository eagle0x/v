module b2s (
    input [3:0]in,
    output [2:0]out
);
  assign out=(in[0]+in[1])+(in[2]+in[3]);
endmodule