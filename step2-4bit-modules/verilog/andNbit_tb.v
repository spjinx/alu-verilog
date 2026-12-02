`timescale 1ns/1ns
module andNbit_tb;
    parameter integer WIDTH    = 4;
    parameter integer RVECTORS = 1000;

    reg  [WIDTH-1:0] a, b;
    wire [WIDTH-1:0] anb;

    andNbit #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .anb(anb));

    integer unsigned i;
    initial begin
        $dumpfile($sformatf("and%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, andNbit_tb);

        if (WIDTH <= 8) begin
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
