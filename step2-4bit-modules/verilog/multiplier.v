module multiplier(
	input wire [3:0] a,
	input wire [3:0] b,
	output wire [3:0] hi,
	output wire [3:0] lo
);
	wire [7:0] p1, p2, p3, p4, sum1, sum2;
	wire c1, c2, c3, c4;
	wire free;

	assign p1 = b[0] ? {4'b0, a} : {8'b0};
	assign p2 = b[1] ? {3'b0, a, 1'b0} : {8'b0};
	assign p3 = b[2] ? {2'b0, a, 2'b0} : {8'b0};
	assign p4 = b[3] ? {1'b0, a, 3'b0} : {8'b0};

	adder4bit a1 (p1[3:0], p2[3:0], 1'b0, sum1[3:0], c1);
	adder4bit a2 (p1[7:4], p2[7:4], c1, sum1[7:4], c2);
	adder4bit a3 (p3[3:0], p4[3:0], c2, sum2[3:0], c3);
	adder4bit a4 (p3[7:4], p4[7:4], c3, sum2[7:4], free);

	adder4bit a5 (sum1[3:0], sum2[3:0], 1'b0, lo, c4);
	adder4bit a6 (sum1[7:4], sum2[7:4], c4, hi, free);
endmodule
