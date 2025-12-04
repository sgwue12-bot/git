// mux2.v
module mux2 (
  input  wire a,
  input  wire b,
  input  wire sel,   // 0 -> a, 1 -> b
  output wire y
);
  assign y = sel ? b : a;
endmodule