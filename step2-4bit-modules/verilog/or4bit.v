module or4bit(
	input wire[3:0] a,
	input wire[3:0] b,
	output wire[3:0] aorb
	
);
	assign aorb = a | b;
endmodule
