`timescale 1ns/1ns
module subtractNbit_tb;
    // Override WIDTH / RVECTORS at compile time:
    //   iverilog … -P subtractNbit_tb.WIDTH=16 -P subtractNbit_tb.RVECTORS=5000
    parameter integer WIDTH    = 4;
    parameter integer RVECTORS = 2000;

    reg  [WIDTH-1:0] a, b;
    reg              bin;
    wire [WIDTH-1:0] diff;
    wire             bout;

    subtractNbit #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .bin(bin),
                                       .diff(diff), .bout(bout));

    integer unsigned i;
    localparam integer COMB_WIDTH = 2*WIDTH + 1;   // bits in {a,b,bin}

    initial begin
        $dumpfile($sformatf("subtract%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, subtractNbit_tb);

        if (WIDTH <= 8) begin
            // Exhaustive sweep for small widths
            for (i = 0; i < (1 << COMB_WIDTH); i = i + 1) begin
                {a, b, bin} = i[COMB_WIDTH-1:0];
                #10;
            end
        end else begin
            // Random vectors for wider widths
            for (i = 0; i < RVECTORS; i = i + 1) begin
                a   = $urandom;
                b   = $urandom;
                bin = $urandom & 1'b1;
                #10;
            end
        end
        $finish;
    end
endmodule
