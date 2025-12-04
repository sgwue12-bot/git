// 파일 이름: sync_counter_tb.v

`timescale 1ns / 1ns

module sync_counter_tb;

// 테스트벤치 내부 신호 정의 (DUT의 입력과 연결)
reg clk;
reg reset_n;
reg enable;

// DUT(Design Under Test)의 출력과 연결
wire [3:0] count;

// ---------------------------------------------
// DUT 인스턴스화
// ---------------------------------------------
sync_counter DUT (
    .clk(clk),
    .reset_n(reset_n),
    .enable(enable),
    .count(count)
);

// ---------------------------------------------
// 클럭 생성
// ---------------------------------------------
localparam CLK_PERIOD = 10; // 10ns 주기 (5ns High, 5ns Low)
initial begin
    clk = 1'b0;
    forever #(CLK_PERIOD / 2) clk = ~clk;
end

// ---------------------------------------------
// 시뮬레이션 제어 및 VCD 파일 생성
// ---------------------------------------------
initial begin
    // VCD 파일 설정
    $dumpfile("counter_output.vcd"); 
    $dumpvars(0, sync_counter_tb); // 현재 모듈(테스트벤치)의 모든 신호 저장

    // 1. 초기 리셋 적용 (reset_n = 0) 및 enable 비활성화
    reset_n = 1'b0; 
    enable = 1'b0;
    #15; // 15ns 대기

    // 2. 리셋 해제 (정상 동작 시작)
    reset_n = 1'b1;
    #5;

    // 3. 카운트 시작
    enable = 1'b1;
    #100; // 100ns 동안 카운트 (10클럭 주기)

    // 4. 카운트 일시 중지
    enable = 1'b0;
    #50;

    // 5. 시뮬레이션 종료
    $finish;
end

endmodule