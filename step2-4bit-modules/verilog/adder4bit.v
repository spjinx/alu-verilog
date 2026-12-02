module adder4bit(
	input wire [3:0] a,
	input wire [3:0] b,
	input wire cin,
	output wire [3:0] sum,
	output wire cout
);
	wire carry1, carry2, carry3;

	fulladder fa1(a[0], b[0], cin, sum[0], carry1);
	fulladder fa2(a[1], b[1], carry1, sum[1], carry2);
	fulladder fa3(a[2], b[2], carry2, sum[2], carry3);
	fulladder fa4(a[3], b[3], carry3, sum[3], cout);
endmodule
