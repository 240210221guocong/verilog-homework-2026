`timescale 1ns/1ns

// 时钟产生模块：输出周期 20ns 的方波
module clk_gen_o(clk);
    output clk;
    reg    clk;

    initial
    begin
        clk = 1'b0;
        forever #10 clk = ~clk;
    end
endmodule

// 双 LED 分频闪烁模块：两个独立计数器分别对时钟分频，
// led_fast 为快闪灯，led_slow 为慢闪灯
module led_blink(clk, led_fast, led_slow);
    input        clk;
    output reg   led_fast;
    output reg   led_slow;

    reg [1:0]    cnt_fast;    // 0~3，数满 4 个时钟翻转一次
    reg [4:0]    cnt_slow;     // 0~19，数满 20 个时钟翻转一次

    initial
    begin
        cnt_fast = 2'd0;
        cnt_slow = 5'd0;
        led_fast = 1'b0;
        led_slow = 1'b0;
    end

    // 快闪计数器
    always @(posedge clk)
    begin
        if (cnt_fast == 2'd3)
        begin
            cnt_fast <= 2'd0;
            led_fast <= ~led_fast;
        end
        else
            cnt_fast <= cnt_fast + 2'd1;
    end

    // 慢闪计数器
    always @(posedge clk)
    begin
        if (cnt_slow == 5'd19)
        begin
            cnt_slow <= 5'd0;
            led_slow <= ~led_slow;
        end
        else
            cnt_slow <= cnt_slow + 5'd1;
    end
endmodule
