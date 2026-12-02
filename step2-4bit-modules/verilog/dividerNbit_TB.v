`timescale 1ns/1ns
module dividerNbit_tb;

    parameter integer WIDTH    = 4;
    parameter integer RVECTORS = 3000;

    reg  [WIDTH-1:0] a, b;
    wire [WIDTH-1:0] quotient, remainder;
    wire [2*WIDTH-1:0] recombined = quotient * b + remainder;

    dividerNbit #(.WIDTH(WIDTH)) dut (.a(a), .b(b),
                                      .quotient(quotient), .remainder(remainder));

    integer unsigned i;
    localparam integer COMB = 2*WIDTH;   // bits in {a,b}

    initial begin
        $dumpfile($sformatf("divider%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, dividerNbit_tb);

        if (WIDTH <= 8) begin
            for (i = 0; i < (1 << COMB); i = i + 1) begin
                {a, b} = i[COMB-1:0];
                #10;
            end
        end else begin
            for (i = 0; i < RVECTORS; i = i + 1) begin
                a = $urandom;
                b = $urandom;
                #10;
            end
        end
        $finish;
    end
endmodule
