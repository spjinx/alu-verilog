module not4bit(
	input wire [3:0] a,
	output wire [3:0] nota
);
	assign nota = ~a;
endmodule
