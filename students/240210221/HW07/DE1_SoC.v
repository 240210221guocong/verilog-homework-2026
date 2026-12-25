module DE1_SoC(KEY_N, LEDR, HEX0_N);
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	reg reset;
	wire clk_1hz, clk_2hz, cout;
	wire [9:0] q;
	wire [3:0] bcd = {2'b00, q[2], q[1]};
	wire a, b, c, d, e, f, g;
	clk_gen_o #(1000000, 50) u_clk_1hz (clk_1hz);
	clk_gen_o #(500000, 50) u_clk_2hz (clk_2hz);
	cd4017 u_cd4017 (~KEY_N[0], reset, 1'b0, cout, q);
	cd4511 u_cd4511 (bcd[0], bcd[1], bcd[2], bcd[3], 1'b0, 1'b1, 1'b1, a, b, c, d, e, f, g);
	initial
	begin reset = 1'b1; #1 reset = 1'b0; end
	assign LEDR = {9'b000000000, (bcd == 4'd0) ? 1'b0 : (bcd == 4'd1) ? clk_1hz : clk_2hz};
	assign HEX0_N = ~{g, f, e, d, c, b, a};
endmodule
