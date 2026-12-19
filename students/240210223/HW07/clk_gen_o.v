`timescale 1ns/1ps
// clk_gen_o.v  时钟发生器 + 快慢闪烁灯
module clk_gen(clk);
	output clk;
	reg clk;

	initial
	begin
		clk = 1'b0;
		forever #10 clk = ~clk;		// 周期 20ns，高、低电平各占一半
	end
endmodule

module led_blink(clk, led_fast, led_slow);
	input clk;
	output reg led_fast;
	output reg led_slow;
	reg [3:0] cnt_fast;			// 快闪计数器
	reg [5:0] cnt_slow;			// 慢闪计数器

	initial
	begin
		cnt_fast = 4'd0;
		cnt_slow = 6'd0;
		led_fast = 1'b0;
		led_slow = 1'b0;
	end

	always @(posedge clk)
	begin
		if (cnt_fast == 4'd4)
		begin
			cnt_fast <= 4'd0;
			led_fast <= ~led_fast;	// 每 5 个时钟翻转一次，快闪
		end
		else
			cnt_fast <= cnt_fast + 4'd1;
	end

	always @(posedge clk)
	begin
		if (cnt_slow == 6'd49)
		begin
			cnt_slow <= 6'd0;
			led_slow <= ~led_slow;	// 每 50 个时钟翻转一次，慢闪
		end
		else
			cnt_slow <= cnt_slow + 6'd1;
	end
endmodule
