module xnor4bit(
	input wire[3:0] a,
	input wire[3:0] b,
	output wire[3:0] axnorb
	
);
	assign axnorb = ~(a ^ b);
endmodule
