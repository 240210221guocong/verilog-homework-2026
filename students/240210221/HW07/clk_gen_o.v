`timescale 1us/1ns
module clk_gen_o(clk);
	output reg clk;
	parameter period = 1000000;
	parameter duty = 50;

	initial
	begin
		clk = 1'b0;
		forever
		begin
			#(period * (100 - duty) / 100) clk = 1'b1;
			#(period * duty / 100) clk = 1'b0;
		end
	end
endmodule
