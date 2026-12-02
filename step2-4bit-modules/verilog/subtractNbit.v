// subtractNbit.v — ripple‑borrow subtractor, scalable width
module subtractNbit #(
    parameter integer WIDTH = 4
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire             bin,
    output wire [WIDTH-1:0] diff,
    output wire             bout
);
    wire [WIDTH:0] br;          // borrow chain
    assign br[0] = bin;
    assign bout  = br[WIDTH];

    genvar i;
    generate
        for (i = 0; i < WIDTH; i = i + 1) begin : G
            subtractor sb (
                .a    (a[i]),
                .b    (b[i]),
                .bin  (br[i]),
                .diff (diff[i]),
                .bout (br[i+1])
            );
        end
    endgenerate
endmodule
