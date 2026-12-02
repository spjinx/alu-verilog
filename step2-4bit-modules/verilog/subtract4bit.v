module subtract4bit(
	input wire [3:0] a,
	input wire [3:0] b,
	input wire bin,
	output wire [3:0] diff,
	output wire bout
);
	wire b1, b2, b3;

	subtractor s0 (a[0], b[0], bin, diff[0], b1);
	subtractor s1 (a[1], b[1], b1, diff[1], b2);
	subtractor s2 (a[2], b[2], b2, diff[2], b3);
	subtractor s3 (a[3], b[3], b3, diff[3], bout);
endmodule
