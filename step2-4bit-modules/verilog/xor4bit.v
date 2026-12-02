module xor4bit(
	input wire[3:0] a,
	input wire[3:0] b,
	output wire[3:0] axorb
	
);
	assign axorb = a ^ b;
endmodule
