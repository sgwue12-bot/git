// 파일 이름: sync_counter.v

module sync_counter (
    input wire clk,          // 클럭 입력
    input wire reset_n,      // 비동기 리셋 입력 (Active Low)
    input wire enable,       // 카운트 활성화
    output reg [3:0] count   // 4비트 카운트 출력
);

// 클럭 에지(상승 엣지) 및 리셋 에지(하강 엣지)에서 동작
always @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin // 리셋이 활성화 (Active Low)
        count <= 4'b0000; // 카운트 0으로 초기화
    end
    else if (enable) begin // 리셋이 해제되고 enable 상태일 때
        count <= count + 1; // 카운트 1 증가
    end
end

endmodule