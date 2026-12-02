`timescale 1ns/1ns

module not_gate_tb;
	reg a;
	wire x;
	
	not_gate dut(a, x);
	
	initial begin
		$dumpfile("not_gate_tb.vcd");
		$dumpvars(0, not_gate_tb);

		a = 0; #10;
		a = 1; #10;
	end
endmodule
