`timescale 1ns/1ps
module DE1_SoC(CLOCK_500Hz,SW,KEY_N,LEDR,HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);
	input CLOCK_500Hz;	input [9:0] SW;	input [3:0] KEY_N;
	output [9:0] LEDR;	output [6:0] HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N;
	wire [9:0] q;	wire cout,reset,key_pulse,clk_gen;	wire [3:0] bcd;
	wire [7:0] div_max;	wire seg_a,seg_b,seg_c,seg_d,seg_e,seg_f,seg_g;
	reg key_prev=1'b1;	reg [7:0] div_cnt=8'd0;	reg blink=1'b0;
	assign div_max=q[2]?8'd124:8'd249;
	clk_gen_o u_clkgen(8'd50,8'd100,clk_gen);
	always@(posedge CLOCK_500Hz)	key_prev<=KEY_N[0];
	assign key_pulse=key_prev&(~KEY_N[0]);	assign reset=q[3];
	cd4017 u_cnt(CLOCK_500Hz,reset,~key_pulse,cout,q);
	assign bcd={2'b00,q[2],q[1]};
	cd4511 u_seg(bcd[3],bcd[2],bcd[1],bcd[0],seg_a,seg_b,seg_c,seg_d,seg_e,seg_f,seg_g);
	always@(posedge CLOCK_500Hz)	if(div_cnt>=div_max) begin	div_cnt<=8'd0;	blink<=~blink;	end	else	div_cnt<=div_cnt+1'b1;
	assign HEX0_N=~{seg_a,seg_b,seg_c,seg_d,seg_e,seg_f,seg_g};
	assign HEX1_N=7'b1111111;	assign HEX2_N=7'b1111111;	assign HEX3_N=7'b1111111;	assign HEX4_N=7'b1111111;	assign HEX5_N=7'b1111111;
	assign LEDR[0]=q[0]?1'b0:blink;	assign LEDR[9:1]=9'b0;
endmodule
