module notNbit #(
    parameter integer WIDTH = 4           // default keeps the old behaviour
)(
    input  wire [WIDTH-1:0] a,
    output wire [WIDTH-1:0] nota
);
    assign nota = ~a;
endmodule