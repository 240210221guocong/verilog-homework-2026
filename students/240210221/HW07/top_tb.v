`timescale 1ns/1ns

module top_tb;

    wire        clk;
    wire        led_fast;
    wire        led_slow;
    wire [1:0]  cnt_fast;
    wire [4:0]  cnt_slow;

    // 按位置关联实例化时钟模块与闪烁模块
    clk_gen_o  u_clk_gen_o (clk);
    led_blink  u_led_blink (clk, led_fast, led_slow);

    assign cnt_fast = u_led_blink.cnt_fast;
    assign cnt_slow = u_led_blink.cnt_slow;

    initial
    begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);
        $monitor("t=%0t  clk=%b  fast=%0d/%b  slow=%0d/%b",
                 $time, clk, cnt_fast, led_fast, cnt_slow, led_slow);
        #2400 $finish;
    end

endmodule
