module aluNbit #(
    parameter integer WIDTH = 4
)(
    input  wire [WIDTH-1:0] a,
    input  wire [WIDTH-1:0] b,
    input  wire             c,          // carry/borrow in
    input  wire [3:0]       ctrl,       // operation select
    output wire [WIDTH-1:0] x,
    output wire [WIDTH-1:0] y,
    output wire             invalid
);
    // --- logic ops ---
    wire [WIDTH-1:0] andout, nandout, orout, norout, xorout, xnorout;
    wire [WIDTH-1:0] notaout, notbout;

    andNbit   #(.WIDTH(WIDTH)) u_and   (.a(a), .b(b), .anb(andout));
    nandNbit  #(.WIDTH(WIDTH)) u_nand  (.a(a), .b(b), .anandb(nandout));
    orNbit    #(.WIDTH(WIDTH)) u_or    (.a(a), .b(b), .aorb(orout));
    norNbit   #(.WIDTH(WIDTH)) u_nor   (.a(a), .b(b), .anorb(norout));
    xorNbit   #(.WIDTH(WIDTH)) u_xor   (.a(a), .b(b), .axorb(xorout));
    xnorNbit  #(.WIDTH(WIDTH)) u_xnor  (.a(a), .b(b), .axnorb(xnorout));
    notNbit   #(.WIDTH(WIDTH)) u_nota  (.a(a), .nota(notaout));
    notNbit   #(.WIDTH(WIDTH)) u_notb  (.a(b), .nota(notbout));

    // --- shift ---
    wire [WIDTH-1:0] ashift0, ashift1;
    shift2xN #(.WIDTH(WIDTH)) u_shift (.a(a), .b(b), .x(ashift0), .y(ashift1));

    // --- arithmetic ---
    wire [WIDTH-1:0] sum, diff;
    wire cout, bout;
    adderNbit    #(.WIDTH(WIDTH)) u_add (.a(a), .b(b), .cin(c), .sum(sum), .cout(cout));
    subtractNbit #(.WIDTH(WIDTH)) u_sub (.a(a), .b(b), .bin(c), .diff(diff), .bout(bout));

    wire [WIDTH-1:0] prodhi, prodlo;
    multiplierNbit #(.WIDTH(WIDTH)) u_mul (.a(a), .b(b), .hi(prodhi), .lo(prodlo));

    wire [WIDTH-1:0] quotient, remainder;
    dividerNbit    #(.WIDTH(WIDTH)) u_div (.a(a), .b(b), .quotient(quotient), .remainder(remainder));

    // --- mux / control ---
    reg [WIDTH-1:0] ox, oy;
    reg iv;
    always @* begin
        iv = 1'b0;
        case (ctrl)
            4'h0: begin ox = {WIDTH{1'b0}}; oy = andout;        end
            4'h1: begin ox = {WIDTH{1'b0}}; oy = nandout;       end
            4'h2: begin ox = {WIDTH{1'b0}}; oy = orout;         end
            4'h3: begin ox = {WIDTH{1'b0}}; oy = norout;        end
            4'h4: begin ox = {WIDTH{1'b0}}; oy = xorout;        end
            4'h5: begin ox = {WIDTH{1'b0}}; oy = xnorout;       end
            4'h6: begin ox = notaout;        oy = notbout;      end
            4'h7: begin ox = ashift0;        oy = ashift1;      end
            4'h8: begin ox = {WIDTH{cout}};  oy = sum;          end
            4'h9: begin ox = {WIDTH{bout}};  oy = diff;         end
            4'hA: begin ox = prodhi;         oy = prodlo;       end
            4'hB: begin ox = quotient;       oy = remainder;    end
            default: begin ox = {WIDTH{1'b0}}; oy = {WIDTH{1'b0}}; iv = 1'b1; end
        endcase
    end

    assign x       = ox;
    assign y       = oy;
    assign invalid = iv;
endmodule
