module sum (
    input  logic [7:0] a,
    input  logic [7:0] b,
    input  logic cin,
    output logic [7:0] s,
    output logic cout
);

    logic [7:0] carry;
    logic [7:0] p;
    logic [3:0] mux_y;
    
    full_adder fa0 (.a(a[0]), .b(b[0]), .cin(cin), .s(s[0]), .p(p[0]), .cout(carry[0]));
    full_adder fa1 (.a(a[1]), .b(b[1]), .cin(carry[0]), .s(s[1]), .p(p[1]), .cout(carry[1]));
    mux mux0 (.s(p[0] & p[1]), .d0(carry[1]), .d1(cin), .y(mux_y[0]));

    full_adder fa2 (.a(a[2]), .b(b[2]), .cin(mux_y[0]), .s(s[2]), .p(p[2]), .cout(carry[2]));
    full_adder fa3 (.a(a[3]), .b(b[3]), .cin(carry[2]), .s(s[3]), .p(p[3]), .cout(carry[3]));
    mux mux1 (.s(p[2] & p[3]), .d0(carry[3]), .d1(mux_y[0]), .y(mux_y[1]));

    full_adder fa4 (.a(a[4]), .b(b[4]), .cin(mux_y[1]), .s(s[4]), .p(p[4]), .cout(carry[4]));
    full_adder fa5 (.a(a[5]), .b(b[5]), .cin(carry[4]), .s(s[5]), .p(p[5]), .cout(carry[5]));
    mux mux2 (.s(p[4] & p[5]), .d0(carry[5]), .d1(mux_y[1]), .y(mux_y[2]));

    full_adder fa6 (.a(a[6]), .b(b[6]), .cin(mux_y[2]), .s(s[6]), .p(p[6]), .cout(carry[6]));
    full_adder fa7 (.a(a[7]), .b(b[7]), .cin(carry[6]), .s(s[7]), .p(p[7]), .cout(carry[7]));
    mux mux3 (.s(p[6] & p[7]), .d0(carry[7]), .d1(mux_y[2]), .y(mux_y[3]));
    assign cout = mux_y[3];
endmodule