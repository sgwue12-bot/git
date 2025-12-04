// adder.v
module adder (
  input  wire [3:0] a,   // 4비트 입력 A
  input  wire [3:0] b,   // 4비트 입력 B
  output wire [4:0] sum  // 5비트 출력 (carry 포함)
);
  assign sum = a + b;
endmodule