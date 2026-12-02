`timescale 1ns/1ns

module shift_tb;

	reg [3:0] in;
	wire [3:0] out;

	shift dut (in, out);

	initial begin
		$dumpfile("shift_tb.vcd");
		$dumpvars (0, shift_tb);

		in = 4'b0000; #10;
		in = 4'b0001; #10;
		in = 4'b0010; #10;
		in = 4'b0011; #10;
		in = 4'b0100; #10;
		in = 4'b0101; #10;
		in = 4'b0110; #10;
		in = 4'b0111; #10;
		in = 4'b1000; #10;
		in = 4'b1001; #10;
		in = 4'b1010; #10;
		in = 4'b1011; #10;
		in = 4'b1100; #10;
		in = 4'b1101; #10;
		in = 4'b1110; #10;
		in = 4'b1111; #10;
	end
endmodule
