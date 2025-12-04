// mux4.v
module mux4 (
  input  wire [3:0] d,     // d[0]..d[3]
  input  wire [1:0] sel,   // 00->d[0], 01->d[1], 10->d[2], 11->d[3]
  output wire       y
);
  assign y = d[sel];
endmodule