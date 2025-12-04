// muxN.v
module muxN #(
  parameter N = 4,            // number of inputs (power of 2)
  parameter WIDTH = 1         // bits per input
) (
  input  wire [N*WIDTH-1:0] d_flat,   // concatenated inputs: {d[N-1], ..., d[0]}
  input  wire [$clog2(N)-1:0] sel,    // select index
  output wire [WIDTH-1:0] y
);
  // Unpack and index
  // Create an array view over the flat bus
  wire [WIDTH-1:0] d [0:N-1];
  genvar i;
  generate
    for (i = 0; i < N; i = i + 1) begin : UNPACK
      assign d[i] = d_flat[i*WIDTH +: WIDTH];
    end
  endgenerate

  assign y = d[sel];
endmodule