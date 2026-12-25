`timescale 1ns/1ps
module DE1_SoC(KEY_N,LEDR,HEX0_N);
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	wire [9:0] q;
	wire clk,co,a,b,c,d,e,f,g;
	reg led1,led2;
	reg [1:0] por;
	initial begin led1=0; led2=0; por=2'b11; end
	always @(posedge clk) por <= {por[0],1'b0};
	always #500000000 led1 = ~led1;
	always #250000000 led2 = ~led2;
	clk_gen_o u_clk(8'd255,8'd255,clk);
	cd4017 u_cd4017(KEY_N[0],por[1]|q[3],1'b0,co,q);
	cd4511 u_cd4511(q[1],q[2],1'b0,1'b0,a,b,c,d,e,f,g);
	assign HEX0_N=~{g,f,e,d,c,b,a};
	assign LEDR={9'b0,(q[1]&led1)|(q[2]&led2)};
endmodule
