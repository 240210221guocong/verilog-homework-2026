`timescale 1us/1ns
module cd4511(A, B, C, D, LE, BL_n, LT_n, a, b, c, d, e, f, g);
	input A, B, C, D;
	input LE, BL_n, LT_n;
	output a, b, c, d, e, f, g;
	reg a, b, c, d, e, f, g;
	reg [3:0] bcd_latch;
	reg [6:0] seg;
	always @(*)
	begin
		if (LE == 1'b0)
			bcd_latch = {D, C, B, A};
	end
	always @(*)
	begin
		case (bcd_latch)
			4'd0: seg = 7'b1111110;
			4'd1: seg = 7'b0110000;
			4'd2: seg = 7'b1101101;
			4'd3: seg = 7'b1111001;
			4'd4: seg = 7'b0110011;
			4'd5: seg = 7'b1011011;
			4'd6: seg = 7'b1011111;
			4'd7: seg = 7'b1110000;
			4'd8: seg = 7'b1111111;
			4'd9: seg = 7'b1111011;
			default: seg = 7'b0000000;
		endcase
	end
	always @(*)
	begin
		if (LT_n == 1'b0)
			{a, b, c, d, e, f, g} = 7'b1111111;
		else if (BL_n == 1'b0)
			{a, b, c, d, e, f, g} = 7'b0000000;
		else
			{a, b, c, d, e, f, g} = seg;
	end
endmodule
