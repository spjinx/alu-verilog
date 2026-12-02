module nand4bit(
	input wire[3:0] a,
	input wire[3:0] b,
	output wire[3:0] anandb
	
);
	assign anandb = ~(a & b);
endmodule
