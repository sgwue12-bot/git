// tb_adder.v
`timescale 1ns/1ps
module tb_adder;
  reg  [3:0] a, b;
  wire [4:0] sum;

  // DUT (Device Under Test) 인스턴스화
  adder uut (
    .a(a),
    .b(b),
    .sum(sum)
  );

  initial begin
    $dumpfile("adder.vcd");   // 파형 파일 이름
    $dumpvars(0, tb_adder);   // tb_adder 모듈의 모든 신호 기록

    // 테스트 케이스
    a = 4'd3; b = 4'd5; #10;   // 3 + 5 = 8
    a = 4'd7; b = 4'd9; #10;   // 7 + 9 = 16
    a = 4'd15; b = 4'd1; #10;  // 15 + 1 = 16
    a = 4'd10; b = 4'd10; #10; // 10 + 10 = 20

    #10 $finish;
  end
endmodule