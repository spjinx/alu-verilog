//input b 3210
//bit 3: direction
	//0 = left
	//1 = right
//bits 2 & 1: shift amount; read left to right
	//01 = 2
	//10 = 1
//bit 0: fill
module shift2x4 (
	input wire [3:0] a,
	input wire [3:0] b,
	output wire [3:0] x,
	output wire [3:0] y
);
	wire dir = b[3];
	wire [1:0] shamt = {b[1], b[2]};
	wire fill = b[0];
	wire [7:0] lshift = {4'b0000, a};
	wire [7:0] rshift = {a, 4'b0000}; 
	reg [7:0] z;
	reg [7:0] zs;
	always @* begin
		if (dir) begin
			case (shamt)
				2'd0: z = rshift;
				2'd1: z = {fill, rshift[7:1]};
				2'd2: z = {{2{fill}}, rshift[7:2]};
				2'd3: z = {{3{fill}}, rshift[7:3]};
			endcase
			zs = z;
		end else begin
			case (shamt)
				2'd0: z = lshift;
				2'd1: z = {lshift[6:0], fill};
				2'd2: z = {lshift[5:0], {2{fill}}};
				2'd3: z = {lshift[4:0], {3{fill}}};
			endcase
			zs = {z[3:0],z[7:4]};
		end
	end
	
	assign x = zs[7:4];
	assign y = zs[3:0];
endmodule
