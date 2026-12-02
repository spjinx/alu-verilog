`timescale 1ns/1ns
module nandNbit_tb;
    //  width & random‑vector count on the command line:
    //     iverilog … -P nandNbit_tb.WIDTH=32 -P nandNbit_tb.RVECTORS=2000
    parameter integer WIDTH    = 4;
    parameter integer RVECTORS = 1000;     // # vectors when random mode is used

    reg  [WIDTH-1:0] a, b;
    wire [WIDTH-1:0] anandb;
    nandNbit #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .anandb(anandb));

    integer unsigned i;
    initial begin
        $dumpfile($sformatf("nand%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, nandNbit_tb);

        if (WIDTH <= 8) begin
            // ---- exhaustive sweep ( (a,b) treated as 2*WIDTH‑bit counter ) ----
            for (i = 0; i < (1 << (2*WIDTH)); i = i + 1) begin
                {a, b} = i;
                #10;
            end
        end
        else begin
            // ---- random vectors for wider buses ----
            for (i = 0; i < RVECTORS; i = i + 1) begin
                a = $urandom;
                b = $urandom;
                #10;
            end
        end
        $finish;
    end
endmodule