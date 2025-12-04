// 4-bit synchronous counter
module counter4 (
    input clk,        // 클럭 입력
    input reset,      // 동기 리셋 (high일 때 초기화)
    output reg [3:0] q // 카운터 값 출력
);

    always @(posedge clk) begin
        if (reset)
            q <= 4'b0000;   // 리셋 시 0으로 초기화
        else
            q <= q + 1;     // 클럭마다 1씩 증가
    end

endmodule