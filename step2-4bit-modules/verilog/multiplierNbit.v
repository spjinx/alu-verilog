// multiplierNbit.v
module multiplierNbit #(
    parameter integer WIDTH = 4
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    output wire [WIDTH-1:0] hi,
    output wire [WIDTH-1:0] lo
);
    wire [2*WIDTH-1:0] product = a * b; // behavioural multiply

    assign lo = product[WIDTH-1:0];     // lower half
    assign hi = product[2*WIDTH-1:WIDTH]; // upper half
endmodule
