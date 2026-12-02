`timescale 1ns/1ns
module notNbit_tb;
    parameter integer WIDTH   = 4;

    //  How many random vectors when WIDTH > 16
    parameter integer RVECTORS = 1000;

    reg  [WIDTH-1:0] a;
    wire [WIDTH-1:0] nota;

    notNbit #(.WIDTH(WIDTH)) dut (.a(a), .nota(nota));

    integer unsigned i;

    initial begin
        $dumpfile($sformatf("not%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, notNbit_tb);

        if (WIDTH <= 16) begin
            // <16
            // use a *sized* 17‑bit constant so (1 << WIDTH) is never 0
            for (i = 0; i < (17'd1 << WIDTH); i = i + 1) begin
                a = i[WIDTH-1:0];
                #10;
            end
        end
        else begin
            // 32
            for (i = 0; i < RVECTORS; i = i + 1) begin
                a = $urandom;      // full‑width random
                #10;
            end
        end
        $finish;
    end
endmodule