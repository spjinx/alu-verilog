`timescale 1ns/1ns
module norNbit_tb;
    //  -P norNbit_tb.WIDTH=32
    parameter integer WIDTH    = 4;
    parameter integer RVECTORS = 1000;   // random vectors when WIDTH > 8

    reg  [WIDTH-1:0] a, b;
    wire [WIDTH-1:0] anorb;

    norNbit #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .anorb(anorb));

    integer unsigned i;
    initial begin
        $dumpfile($sformatf("nor%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, norNbit_tb);

        if (WIDTH <= 8) begin
            // 2*WIDTH-bit
            for (i = 0; i < (1 << (2*WIDTH)); i = i + 1) begin
                {a, b} = i;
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
