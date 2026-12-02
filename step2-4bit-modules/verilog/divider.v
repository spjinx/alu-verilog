`timescale 1ns/1ns

module divider(
	input wire [3:0] a,
	input wire [3:0] b,
	output wire [3:0] quotient,
	output wire [3:0] remainder
);

	reg [3:0] tempa, tempb, tempq, tempr;
	integer i;

	always @(*) begin
		if (b > a) begin
			tempq = 4'b0;
			tempr = a;
		end if (b == 4'd0) begin
			tempq = 4'b0;
			tempr = 4'b0;
		end if (b == 4'd1) begin
			tempq = a;
			tempr = 4'b0;
		end else begin
			for(i = 0; i < 16; i = i + 1) begin
				if ((b * i) > a) begin
					tempq = i - 1;
					tempr = a - (b * tempq);
					i = 16;
					#1;
				end if ((b * i) == a) begin
					tempq = i;
					tempr = 4'b0;
					i = 16;
					#1;
				end
			end
		end	
	end
	assign quotient = tempq;
	assign remainder = tempr;
endmodule
