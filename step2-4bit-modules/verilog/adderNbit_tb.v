`timescale 1ns/1ns
module adderNbit_tb;
    parameter integer WIDTH    = 4;
    parameter integer RVECTORS = 2000;

    reg  [WIDTH-1:0] a, b;
    reg              cin;
    wire [WIDTH-1:0] sum;
    wire             cout;

    adderNbit #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    integer unsigned i;
    localparam integer COMB_WIDTH = 2*WIDTH + 1;  // bits in {a,b,cin}

    initial begin
        $dumpfile($sformatf("adder%0dbit_tb.vcd", WIDTH));
        $dumpvars(0, adderNbit_tb);

        if (WIDTH <= 8) begin
            for (i = 0; i < (1 << COMB_WIDTH); i = i + 1) begin
                {a, b, cin} = i[COMB_WIDTH-1:0];
                #10;
            end
        end else begin
            for (i = 0; i < RVECTORS; i = i + 1) begin
                a   = $urandom;
                b   = $urandom;
                cin = $urandom & 1'b1;
                #10;
            end
        end
        $finish;
    end
endmodule
