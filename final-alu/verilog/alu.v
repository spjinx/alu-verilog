module alu(
	input wire [3:0] a,
	input wire [3:0] b,
	input wire c,
	input wire [3:0] ctrl,
	output wire [3:0] x,
	output wire [3:0] y,
	output wire invalid
);
	wire [3:0] andout, nandout, orout, norout, xorout,
		 xnorout, notaout, notbout, sum, diff;
	wire cout, bout;
	wire [3:0] ashift0, ashift1, prodhi, prodlo, quotient, remainder;

	AND4bit m0 (a,b,andout);
	nand4bit m1 (a,b,nandout);
	or4bit m2 (a,b,orout);
	nor4bit m3 (a,b,norout);
	xor4bit m4 (a,b,xorout);
	xnor4bit m5 (a,b,xnorout);
	not4bit m6a (a,notaout);
	not4bit m6b (b,notbout);
	shift2x4 m7 (a,b,ashift0,ashift1);
	adder4bit m8 (a,b,c,sum,cout);
	subtract4bit m9 (a,b,c,diff,bout);
	multiplier mA (a,b,prodhi,prodlo);
	divider mB (a,b,quotient,remainder);
	
	reg [3:0] outputx, outputy;
	reg iv;

	always @(*) begin
		case (ctrl)
			4'h0: begin
				outputx = 4'b0;
				outputy = andout;
				iv = 1'b0;
			end
			4'h1: begin
				outputx = 4'b0;
				outputy = nandout;
				iv = 1'b0;
			end
			4'h2: begin
				outputx = 4'b0;
				outputy = orout;
				iv = 1'b0;
			end
			4'h3: begin
				outputx = 4'b0;
				outputy = norout;
				iv = 1'b0;
			end
			4'h4: begin
				outputx = 4'b0;
				outputy = xorout;
				iv = 1'b0;
			end
			4'h5: begin
				outputx = 4'b0;
				outputy = xnorout;
				iv = 1'b0;
			end
			4'h6: begin
				outputx = notaout;
				outputy = notbout;
				iv = 1'b0;
			end
			4'h7: begin
				outputx = ashift0;
				outputy = ashift1;
				iv = 1'b0;
			end
			4'h8: begin
				outputx = {4{cout}};
				outputy = sum;
				iv = 1'b0;
			end
			4'h9: begin
				outputx = {4{bout}};
				outputy = diff;
				iv = 1'b0;
			end
			4'hA: begin
				outputx = prodhi;
				outputy = prodlo;
				iv = 1'b0;
			end
			4'hB: begin
				outputx = quotient;
				outputy = remainder;
				iv = 1'b0;
			end
			default: begin
				outputx = 4'b0;
				outputy = 4'b0;
				iv = 1'b1;
			end
		endcase
	end
	assign x = outputx;
	assign y = outputy;
	assign invalid = iv;
endmodule
