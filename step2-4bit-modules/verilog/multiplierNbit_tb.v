`timescale 1ns/1ns
module multiplierNbit_tb;
    parameter integer WIDTH    = 8;
    parameter integer RVECTORS = 3000;

    reg  [WIDTH-1:0] a, b;
    wire [WIDTH-1:0] hi, lo;
    wire [2*WIDTH-1:0] product = {hi, lo};

    multiplierNbit #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .hi(hi), .lo(lo));

    integer unsigned i;
    localparam integer COMB = 2*WIDTH;

    initial begin
        $dumpfile($sformatf("multiplier%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, multiplierNbit_tb);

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
