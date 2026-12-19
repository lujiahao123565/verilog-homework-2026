`timescale 1ns/1ps
// top_tb.v  时钟发生器与快慢闪烁灯测试
module top_tb;
	wire clk;
	wire led_fast;
	wire led_slow;
	wire [3:0] cnt_fast;
	wire [5:0] cnt_slow;

	clk_gen u_clk(clk);
	led_blink u_led_blink(clk, led_fast, led_slow);

	assign cnt_fast = u_led_blink.cnt_fast;
	assign cnt_slow = u_led_blink.cnt_slow;

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		#2000 $finish;
	end

	initial
		$monitor("time=%0t clk=%b cnt_fast=%0d led_fast=%b cnt_slow=%0d led_slow=%b",
			$time, clk, cnt_fast, led_fast, cnt_slow, led_slow);
endmodule
