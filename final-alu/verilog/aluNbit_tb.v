`timescale 1ns/1ns
module aluNbit_tb;
    // override like:  -P aluNbit_tb.WIDTH=16  -P aluNbit_tb.RVECTORS=10000
    parameter integer WIDTH    = 4;
    parameter integer RVECTORS = 10000;

    reg  [WIDTH-1:0] a, b;
    reg              c;
    reg  [3:0]       ctrl;
    wire [WIDTH-1:0] x, y;
    wire             invalid;

    aluNbit #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .c(c), .ctrl(ctrl), .x(x), .y(y), .invalid(invalid));

    integer unsigned i;
    localparam integer COMB = 2*WIDTH + 1 + 4; // a,b,c,ctrl

    initial begin
        $dumpfile($sformatf("alu%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, aluNbit_tb);

        if (WIDTH <= 4) begin
            // Exhaustive:  (a,b,c,ctrl)
            for (i = 0; i < (1 << COMB); i = i + 1) begin
                {a, b, c, ctrl} = i[COMB-1:0];
                #10;
            end
        end else begin
            // Random
            for (i = 0; i < RVECTORS; i = i + 1) begin
                a    = $urandom;
                b    = $urandom;
                c    = $urandom & 1'b1;
                ctrl = $urandom % 16;
                #10;
            end
        end
        $finish;
    end
endmodule
