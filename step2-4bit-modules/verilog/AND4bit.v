module AND4bit(
	input wire[3:0] a,
	input wire[3:0] b,
	output wire[3:0] anb
	
);
	assign anb = a & b;
endmodule
