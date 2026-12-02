// norNbit.v
module norNbit #(
    parameter integer WIDTH = 4
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    output wire [WIDTH-1:0] anorb
);
    assign anorb = ~(a | b);
endmodule
