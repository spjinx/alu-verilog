module dividerNbit #(
    parameter integer WIDTH = 4
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    output reg  [WIDTH-1:0] quotient,
    output reg  [WIDTH-1:0] remainder
);
    always @* begin
        if (b == 0) begin
            quotient  = {WIDTH{1'b0}};
            remainder = {WIDTH{1'b0}};
        end else begin
            quotient  = a / b;
            remainder = a % b;
        end
    end
endmodule
