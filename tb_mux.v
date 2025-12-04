// tb_mux.v
`timescale 1ns/1ps
module tb_mux;
  reg  a, b, sel;
  wire y2;

  reg  [3:0] d4;
  reg  [1:0] sel4;
  wire y4;

  // N:1 parameterized example (N=4, WIDTH=1)
  reg  [3:0] d_flat;
  reg  [1:0] selN;
  wire yN;

  // DUTs
  mux2 u_mux2(.a(a), .b(b), .sel(sel), .y(y2));
  mux4 u_mux4(.d(d4), .sel(sel4), .y(y4));
  muxN #(.N(4), .WIDTH(1)) u_muxN(.d_flat(d_flat), .sel(selN), .y(yN));

  initial begin
    $dumpfile("mux.vcd");
    $dumpvars(0, tb_mux);

    // 2:1 mux sweep
    a = 0; b = 1; sel = 0;
    #10 sel = 1;
    #10 a = 1; b = 0; sel = 0;
    #10 sel = 1;

    // 4:1 mux sweep
    d4 = 4'b0101; sel4 = 2'b00; // expect d4[0]=1
    #10 sel4 = 2'b01;           // expect d4[1]=0
    #10 sel4 = 2'b10;           // expect d4[2]=1
    #10 sel4 = 2'b11;           // expect d4[3]=0

    // N:1 mux sweep (same values as d4)
    d_flat = d4; selN = 2'b00;
    #10 selN = 2'b01;
    #10 selN = 2'b10;
    #10 selN = 2'b11;

    #10 $finish;
  end
endmodule