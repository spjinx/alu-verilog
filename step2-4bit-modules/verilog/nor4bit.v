module nor4bit(
	input wire[3:0] a,
	input wire[3:0] b,
	output wire[3:0] anorb
	
);
	assign anorb = ~(a | b);
endmodule
